#!/bin/bash

log_files="$1"

if [[ -z "$log_files" ]]
then
    log_files="/workspace/logSaved/*/griffin.log"
    echo "log files not set. use $log_files by default."
fi

test -e /tmp/grep_result || grep "#0 .*(.*0x" $log_files -r --binary-files=text > /tmp/grep_result
test -e /tmp/uniq_crash_top_bt || cat /tmp/grep_result | sed "s/^.*force_exit_all\] #0 0x[0-9a-z]* (//" | sed 's/+.*$//' | sort | uniq > /tmp/uniq_crash_top_bt

test -e /tmp/files_to_reproduce_crashes || while IFS= read -r bt
do 
    grep -m 1 "$bt" /tmp/grep_result --binary-files=text | sed 's/:.*$//'
done < /tmp/uniq_crash_top_bt > /tmp/files_to_reproduce_crashes

# log -> crashes (untrim)
mkdir -p /crashes_untrim/
while IFS= read -r crash_log_file
do
    /workspace/scripts/analysis_logs.sh < "$crash_log_file" > /tmp/xxx
    /workspace/scripts/testt < /tmp/xxx || cp /tmp/xxx /crashes_untrim/ --backup=numbered
done < /tmp/files_to_reproduce_crashes

# crashes (untrim) -> crashes (trim)
mkdir -p /crashes_trim/
for x in /crashes_untrim/*
do
    /workspace/bld_griffin/extensions/poc_trimmer "$x" /workspace/scripts/testt > /crashes_trim/"$(basename "$x")";
done

# crashes (trim) -> pocs with backtrace
mkdir -p /pocs/
for x in /crashes_trim/*
do
    pocfile=/pocs/"$(basename "$x")"
    test -e "$pocfile" && continue

    mv /workspace/logSaved /workspace/logSavedBackup --backup=numbered
    /workspace/scripts/testt < "$x" || {
        cat "$x"
        echo "/*"
        grep "force_exit_all" -r -h /workspace/logSaved --binary-files=text
        echo "*/"
    } > "$pocfile"

done
