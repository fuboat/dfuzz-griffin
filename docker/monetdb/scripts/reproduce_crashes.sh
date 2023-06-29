#!/bin/bash

log_files="$1"

if [[ -z "$log_files" ]]
then
    log_files="/workspace/logSaved/*/griffin.log"
    echo "log files not set. use $log_files by default."
fi

### Deprecated code.
# test -e /tmp/grep_result || grep "#0 .*(.*0x" $log_files -r --binary-files=text > /tmp/grep_result
# test -e /tmp/uniq_crash_top_bt || cat /tmp/grep_result | sed "s/^.*force_exit_all\] #0 0x[0-9a-z]* (//" | sed 's/+.*$//' | sort | uniq > /tmp/uniq_crash_top_bt
# test -e /tmp/files_to_reproduce_crashes || while IFS= read -r bt
# do 
#     grep -m 1 "$bt" /tmp/grep_result | sed 's/:.*$//'
# done < /tmp/uniq_crash_top_bt > /tmp/files_to_reproduce_crashes

# RED='\033[0;31m'
# GREEN='\033[0;32m'
# NC='\033[0m' # No Color

find / -wholename "$log_files" 2> /dev/null | while read -r x
do
    echo "Processing logfile $x..."

    ## check if it is a crash in log.
    if ! tail -100 "$x" | grep "force_exit_all" "$x"
    then
        tput setaf 1
        tput bold
        echo "The log does not contain crash. Ignore."
        tput sgr0
        continue
    fi

    ## check if current is a new uniq crash.
    bt="$(tail -100 "$x" | grep '#0 .*(.*0x' --binary-files=text | sed 's/^.*force_exit_all\] #0 0x[0-9a-z]* (//' | sed 's/+.*$//')"
    if grep "$bt" /tmp/uniq_crash_top_bt
    then
        ## if the bt is already found, continue.
        tput setaf 1
        tput bold
        echo "A duplicated crash (top backtrace: $bt). Ignore."
        tput sgr0
        continue
    fi

    if ! /workspace/scripts/analysis_logs.sh < "$x" | /workspace/scripts/testt
    then
        if ! /workspace/scripts/analysis_logs.sh < "$x" | /workspace/scripts/testt
        then
            ## save the uniq crash.
            logfile="$(find /workspace/logSaved/ -name "griffin.log" | sort | uniq | tail -1)"
            bt="$(grep '#0 .*(.*0x' "$logfile" --binary-files=text | sed 's/^.*force_exit_all\] #0 0x[0-9a-z]* (//' | sed 's/+.*$//')"
            echo "$bt" >> /tmp/uniq_crash_top_bt
            echo "$x" >> /tmp/files_to_reproduce_crashes
            tput setaf 2
            tput bold
            echo "New unique crash found: [$bt]."
            tput sgr0
        else
            tput setaf 1
            tput bold
            echo "The crash cannot be reproduced. Ignore."
            tput sgr0
        fi
    else
        tput setaf 1
        tput bold
        echo "The crash cannot be reproduced. Ignore."
        tput sgr0
    fi
done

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
