#!/bin/bash

export LLVM_PROFILE_FILE="/dev/shm/default.profraw%9m%c"
export AFL_BENCH_JUST_ONE=1
# export AFL_PERSISTENT_RECORD=100 SQLSIM_LIMIT_MERGE=1
export SQLSIM_TIMEOUT_MS=1000 PORT_FOR_FUZZ=9999 PORT_FOR_CLIENT=8888 AFL_FAST_CAL=1 SQLSIM_DISABLE_STARTUP_RESTART=1
export SQLSIM_SERVER_PORT=$PORT_FOR_CLIENT AFL_PERSISTENT_RECORD=10 SQLSIM_DISABLE_SELF_MUTATE=1 SQLSIM_LIMIT_MERGE=1 AFL_DISABLE_TRIM=1 SQLSIM_CLIENT_KILL_SERVER_CMD="/root/sqlsim_client_kill_pg.sh $PORT_FOR_CLIENT > /dev/null 2> /dev/null" SQLSIM_CLIENT_INIT_SHELL_CMD="/root/sqlsim_client_init_pg.sh $PORT_FOR_CLIENT > /dev/null 2> /dev/null" SQLSIM_CUSTOM_DBNAME_CONN_CMD="hostaddr=127.0.0.1 port=$PORT_FOR_CLIENT dbname=%s user=postgres connect_timeout=4" SQLSIM_CLIENT_CONN_CMD="hostaddr=127.0.0.1 port=$PORT_FOR_CLIENT dbname=x user=postgres connect_timeout=4" AFL_CUSTOM_MUTATOR_ONLY=1 AFL_CUSTOM_MUTATOR_LIBRARY=/root/merge.so SQLSIM_WHOLE_TESTCASE=1 SQLSIM_LIMIT_MERGE=1 AFL_SHUFFLE_QUEUE=1 AFL_NO_AFFINITY=1 SQLSIM_DRIVER_CONN_CMD="hostaddr=127.0.0.1 port=$PORT_FOR_FUZZ dbname=x user=postgres connect_timeout=4" LD_PRELOAD=/usr/local/lib/libpq.so AFL_PRELOAD=/usr/local/lib/libpq.so SQLSIM_TARGET_ENV="SQLSIM_DISABLE_STARTUP_RESTART='' SQLSIM_CLIENT_INIT_SHELL_CMD='LSAN_OPTIONS=detect_leaks=0 /root/sqlsim_client_init_pg.sh $PORT_FOR_FUZZ /root/bin_coverage/usr/local/pgsql/bin/postgres' SQLSIM_CLIENT_KILL_SERVER_CMD='/root/sqlsim_client_kill_pg.sh $PORT_FOR_FUZZ' SQLSIM_CUSTOM_DBNAME_CONN_CMD='hostaddr=127.0.0.1 port=$PORT_FOR_FUZZ dbname=%s user=postgres connect_timeout=4' SQLSIM_CLIENT_CONN_CMD='hostaddr=127.0.0.1 port=$PORT_FOR_FUZZ user=postgres connect_timeout=4 dbname=x' SQLSIM_SERVER_PORT='$PORT_FOR_FUZZ'"
export LD_PRELOAD=/usr/local/lib/libpq.so AFL_PRELOAD=/usr/local/lib/libpq.so
# chown -R postgres /root/input-set/
# chown postgres    /root/
sudo -E -u postgres /root/AFLplusplus/afl-fuzz -i /root/out-forever/default/queue -o /root/out-forever2 -t 100000 -- /root/autodriver
llvm-profdata-15 merge -sparse /dev/shm/default.profraw* -o default.profdata; llvm-cov-15 report /root/bin_coverage/usr/local/pgsql/bin/postgres -instr-profile=default.profdata 