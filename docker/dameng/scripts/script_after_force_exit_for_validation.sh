#!/bin/bash

[[ -n $GRIFFIN_CONTAINER ]] || { echo "the script should run in griffin docker container."; exit 1; }

unset LD_PRELOAD
unset LD_LIBRARY_PATH

log_dir_parent=/workspace/logSavedValidate/

mkdir -m 777 -p ${log_dir_parent}

id=$(ls "${log_dir_parent}" | wc -l)
full_id=id_$(printf "%06d" "$id")_$(date +"%Y%m%d_%Hh%Mm%Ss")
# save current logs
log_dir=/workspace/logSavedValidate/"$full_id"
mkdir -m 777 -p "$log_dir"/
cp /workspace/logs2/* "$log_dir"/

# clean existing logs
for x in /workspace/logs2/*
do
    cat /dev/null > "$x"
done

mkdir -p /workspace/crashValidate/

if [[ -z "$SQLSIM_DAMENG_INIT_SQL" ]]
then
    SQLSIM_DAMENG_INIT_SQL="CREATE TABLE x (x INT PRIMARY KEY); INSERT INTO x VALUES (0), (1);"
fi

# get current test cases
if grep force_exit "$log_dir"/griffin.log
then
    echo -n "$SQLSIM_DAMENG_INIT_SQL" | tr ';' '\n' | sed 's/$/;/'    > /workspace/crashValidate/"$full_id".sql
    cat "$log_dir"/griffin.log | /workspace/scripts/analysis_logs.sh >> /workspace/crashValidate/"$full_id".sql
    echo -e "\n\n/*"                                                 >> /workspace/crashValidate/"$full_id".sql
    grep force_exit "$log_dir"/griffin.log --binary-files=text       >> /workspace/crashValidate/"$full_id".sql
    echo -e "*/"                                                     >> /workspace/crashValidate/"$full_id".sql

    mkdir -p /workspace/crashUnique/

    # uniq crashes

    grep_result=$(mktemp)
    grep "#0 .*(.*0x" /workspace/crashUnique/ -r --binary-files=text | sed "s/^.*force_exit_all\] #0 0x[0-9a-z]* (//" | sed 's/+.*$//' > $grep_result
    current_bt_top=$(grep "#0 .*(.*0x" /workspace/crashValidate/"$full_id".sql --binary-files=text | sed "s/^.*force_exit_all\] #0 0x[0-9a-z]* (//" | sed 's/+.*$//')
    if ! grep -q "$current_bt_top" $grep_result
    then
        cp /workspace/crashValidate/"$full_id".sql /workspace/crashUnique/
    fi
    rm $grep_result
fi
