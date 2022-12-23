#!/bin/bash
export LLVM_PROFILE_FILE="/root/default.profraw%9m%c"
touch /dev/shm/sqlsim.db  /dev/shm/split.db
ln -sf /dev/shm/sqlsim.db /tmp
ln -sf /dev/shm/split.db  /tmp
AFL_FAST_CAL=1 SQLSIM_TIMEOUT_MS=100 SQLSIM_DISABLE_TIMEOUT=1 SQLSIM_DISABLE_SELF_MUTATE=1 SQLSIM_WHOLE_TESTCASE=1 SQLSIM_LIMIT_MERGE=1 AFL_DISABLE_TRIM=1 LD_PRELOAD=/root/bin_original/usr/local/lib/libsqlite3.so AFL_SHUFFLE_QUEUE=1 AFL_NO_AFFINITY=1 AFL_CUSTOM_MUTATOR_ONLY=1 AFL_CUSTOM_MUTATOR_LIBRARY=/root/merge.so /root/AFLplusplus/afl-fuzz -i /root/input-set/ -o /dev/shm/xxx -t 20 -- /root/autodriver
