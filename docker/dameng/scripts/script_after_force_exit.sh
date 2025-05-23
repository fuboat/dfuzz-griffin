#!/bin/bash

[[ -n $GRIFFIN_CONTAINER ]] || { echo "the script should run in griffin docker container."; exit 1; }

unset LD_PRELOAD
unset LD_LIBRARY_PATH

log_dir_parent=/workspace/logSaved/

mkdir -m 777 -p ${log_dir_parent}

id=$(ls "${log_dir_parent}" | wc -l)

# save current logs
log_dir=/workspace/logSaved/id_$(printf "%06d" "$id")_$(date +"%Y%m%d_%Hh%Mm%Ss")
mkdir -m 777 -p "$log_dir"/
cp /workspace/logs/* "$log_dir"/

# clean existing logs
for x in /workspace/logs/*
do
    cat /dev/null > "$x"
done

# get current test cases
# run in dsnForValidation
# clean tmp test case

source /workspace/scripts/base_env.sh
source /workspace/scripts/env.sh

set +e

# testcase=$(mktemp)
# cat "$log_dir"/griffin.log | /workspace/scripts/analysis_logs.sh > $testcase
# mkdir -p /workspace/logs2
# export GRIFFIN_LOG_PATH=/workspace/logs2/griffin.log
# export SQLSIM_TESTCASE_OUTPUT_PATH=/workspace/logs2/griffin.log
# kill -9 $(pgrep -f dsnForValidation)
# /workspace/bld_griffin_dynamic/autodriver_odbc_v5_aflpp dsnForValidation < $testcase
# rm $testcase
