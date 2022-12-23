#!/bin/bash

export LLVM_PROFILE_FILE="/root/default.profraw%9m%c"

custom_mutator="$1"

if [[ -z "$custom_mutator" ]]
then
    custom_mutator="/root/merge.so"
fi

/root/build_fast_dir.sh
export AFL_PRELOAD=/root/bin_original/usr/local/mysql/lib/libmysqlclient.so LD_PRELOAD=/root/bin_original/usr/local/mysql/lib/libmysqlclient.so AFL_DISABLE_TRIM=1 AFL_NO_AFFINITY=1
export SQLSIM_DISABLE_STARTUP_RESTART=1 SQLSIM_CONN_PORT=1000 SQLSIM_CONN_IP=127.0.0.1 SQLSIM_USERNAME=root SQLSIM_KILL_SERVER="/root/sqlsim_client_kill_mysql.sh 1000" SQLSIM_RESTART_SERVER="/root/sqlsim_client_init_mysql.sh 1000"
export SQLSIM_TARGET_ENV="SQLSIM_DISABLE_STARTUP_RESTART='' SQLSIM_CONN_PORT='2000' SQLSIM_CONN_IP='127.0.0.1' SQLSIM_USERNAME='root' SQLSIM_KILL_SERVER='/root/sqlsim_client_kill_mysql.sh 2000' SQLSIM_RESTART_SERVER='/root/sqlsim_client_init_mysql.sh 2000 /usr/local/mysql/bin/mysqld'"
export SQLSIM_TIMEOUT_MS=1000
export SQLSIM_DISABLE_SELF_MUTATE=1 SQLSIM_LIMIT_MERGE=1 AFL_DISABLE_TRIM=1 AFL_FAST_CAL=1 AFL_CUSTOM_MUTATOR_ONLY=1 AFL_CUSTOM_MUTATOR_LIBRARY="$custom_mutator" SQLSIM_WHOLE_TESTCASE=1
/root/AFLplusplus/afl-fuzz -i /root/input-set/ -o /dev/shm/xxx -t 100000 -- /root/autodriver
