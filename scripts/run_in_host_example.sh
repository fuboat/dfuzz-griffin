#!/bin/bash

SCRIPT_DIR=$(dirname -- "$( readlink -f -- "$0"; )")
cd "$SCRIPT_DIR"/ || exit 1
cd .. || exit 1

export SQLSIM_POSTGRES_URI=postgres://postgres:mysecretpassword@172.17.0.1:5432/postgres 
export SQLSIM_DSN_NAME=postgres-to-fuzz
export AFL_CUSTOM_MUTATOR_LIBRARY=./build/custom_mutator/libmerge_odbc_ver_dynamic.so 
export AFL_CRASH_EXITCODE=88
export SQLSIM_TIMEOUT_MS=1000 
export AFL_FAST_CAL=1
export AFL_DISABLE_TRIM=1
export AFL_CUSTOM_MUTATOR_ONLY=1
./build/aflpp_dependencies/AFLplusplus-LEGO/bin/afl-fuzz -i /root/jingzhou_workspace/postgre-rel15/seed/ -o /tmp/out2 -t 100000 -- ./build/autodriver_odbc_v5_aflpp postgres-to-fuzz

export SQLSIM_TEST_MUTATOR=./build/custom_mutator/libmerge_odbc_ver_dynamic.so 
./build/extensions/custom_mutator_tester 10 xxx??? /tmp/out