#!/bin/bash

in_dir="$1"
export LLVM_PROFILE_FILE="/dev/shm/default.profraw%9m%c"
touch /dev/shm/sqlsim.db  /dev/shm/split.db
ln -sf /dev/shm/sqlsim.db /tmp
ln -sf /dev/shm/split.db  /tmp
SQLSIM_DISABLE_TIMEOUT=1 AFL_FAST_CAL=1 SQLSIM_TIMEOUT_MS=1000 LD_PRELOAD=/root/bin_coverage/usr/local/lib/libduckdb.so SQLSIM_DISABLE_SELF_MUTATE=1 SQLSIM_WHOLE_TESTCASE=1 SQLSIM_LIMIT_MERGE=1 AFL_DISABLE_TRIM=1 AFL_SHUFFLE_QUEUE=1 AFL_NO_AFFINITY=1 AFL_CUSTOM_MUTATOR_ONLY=1 AFL_CUSTOM_MUTATOR_LIBRARY=/root/merge.so /root/AFLplusplus/afl-fuzz \
 -i $in_dir -o /dev/shm/xxx2 -t 1000 -n -- /root/autodriver_coverage
llvm-profdata-15 merge -sparse /dev/shm/default.profraw* -o default.profdata; llvm-cov-15 report /root/bin_coverage/usr/local/bin/duckdb -instr-profile=default.profdata 