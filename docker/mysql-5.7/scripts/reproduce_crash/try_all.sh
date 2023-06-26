#!/bin/bash

d="$1"

if [[ -z $d ]]
then
    echo "Please set \$1 as the dir of griffin.log* ."
    exit 1;
fi

rm -rf /ind
cp "$d" /ind/ -r
sed -i 's/^.*force_exit_all.*$//' /ind/griffin.log
echo -e "\n[GRIFFIN DEBUG][TESTCASE ONEONE END]\n" >> /ind/griffin.log
rm -rf /outd
python3 /workspace/scripts/reproduce_crash/split_logs_into_testcases.py --log_dir=/ind --output_dir=/outd --after="[attach_all_child start] /workspace/fuzzing/my_8888" --meta
source /workspace/scripts/base_env.sh
source /workspace/scripts/env.sh

while killall -9 my_8888
do
    sleep 0.3
done

SQLSIM_RUN_CASES_IN_DIR=/outd/ SQLSIM_TIMEOUT_MS=100000 /workspace/bld_griffin/autodriver_odbc_v5_aflpp dsnForFuzzer || true

if ! pgrep my_8888 1>&2
then 
    # server crashed.
    echo "Server crashed." 1>&2
    kill -SIGABRT $$
else
    echo "Server normal." 1>&2
fi
