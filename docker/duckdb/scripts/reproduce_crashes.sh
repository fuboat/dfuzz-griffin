#!/bin/bash

TRIMDIR=/workspace/trimming

mkdir -p "$TRIMDIR"

cd "$TRIMDIR" || exit 1

# grep "#0" /workspace/logSaved/*/griffin.log --binary-files=text
# grep "#1.*(abort" -h -A 1 /workspace/logSaved/*/griffin.log --binary-files=text | grep "#2"
# grep "#2.*sanitizer.*Abort" -h -A 6 /workspace/logSaved/*/griffin.log --binary-files=text | grep "#7"
# grep "#9.*__asan.*ReportGenericError" -h -A 1 /workspace/logSaved/*/griffin.log --binary-files=text | grep "#10"

# sed "s/0x[0-9a-z]*//" | sort | uniq

grep_command() {

    search_path="/workspace/logSaved/*/griffin.log"

    grep "#0"                               $search_path --binary-files=text
    grep "#1.*(abort"                       $search_path -A 1 --binary-files=text | grep "#2"
    grep "#2.*sanitizer.*Abort"             $search_path -A 6 --binary-files=text | grep "#7"
    grep "#9.*__asan.*ReportGenericError"   $search_path -A 1 --binary-files=text | grep "#10"
}

test -e grep_result || grep_command > grep_result
test -e uniq_crash_top_bt || cat grep_result | sed "s/^.*force_exit_all\] #[0-9]* 0x[0-9a-z]* (//" | sed 's/+.*$//' | sort | uniq > uniq_crash_top_bt

test -e files_to_reproduce_crashes || while IFS= read -r bt
do 
    grep -m 1 "$bt" grep_result | sed 's/:.*$//'
done < uniq_crash_top_bt > files_to_reproduce_crashes

# log -> crashes (untrim)
mkdir -p crashes_untrim/
while IFS= read -r crash_log_file
do
    /workspace/scripts/analysis_logs.sh < "$crash_log_file" > xxx
    /workspace/scripts/testt < xxx || cp xxx crashes_untrim/ --backup=numbered
done < files_to_reproduce_crashes

# crashes (untrim) -> crashes (trim)
mkdir -p crashes_trim/
for x in crashes_untrim/*
do
    /workspace/bld_griffin/extensions/poc_trimmer "$x" /workspace/scripts/testt > crashes_trim/"$(basename "$x")";
done

# crashes (trim) -> pocs with backtrace
mkdir -p pocs/
for x in crashes_trim/*
do
    pocfile=pocs/"$(basename "$x")"
    test -e "$pocfile" && continue

    mv /workspace/logSaved /workspace/logSavedBackup --backup=numbered
    /workspace/scripts/testt < "$x" || {
        cat "$x"
        echo "/*"
        grep "force_exit_all" -r -h /workspace/logSaved --binary-files=text
        echo "*/"
    } > "$pocfile"

done
