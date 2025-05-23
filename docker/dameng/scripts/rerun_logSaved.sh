source /workspace/scripts/base_env.sh
source /workspace/scripts/env.sh

set +e

mkdir -p /workspace/logSavedBackup

if [ ! -e /workspace/logSaved/* ]
then
    echo "========== /workspace/logSaved is empty. No more logs to analyze. ============"
    exit 1
fi

for logfiledir in /workspace/logSaved/*
do

    logfilepath="$logfiledir"/griffin.log

    echo "========== Analyzing $logfilepath ... =========="

    testcase=$(mktemp)
    cat "$logfilepath" | /workspace/scripts/analysis_logs.sh > $testcase
    mkdir -p /workspace/logs2
    export GRIFFIN_LOG_PATH=/workspace/logs2/griffin.log
    export SQLSIM_TESTCASE_OUTPUT_PATH=/workspace/logs2/griffin.log
    kill -9 $(pgrep -f dsnForValidation)
    timeout 100s /workspace/bld_griffin_dynamic/autodriver_odbc_v5_aflpp dsnForValidation < $testcase > /dev/null 2> /dev/null
    rm "$testcase"

    mv $logfiledir /workspace/logSavedBackup --backup=numbered
done
