#!/bin/bash

test -n "$SQLSIM_SHMID_VALUE" || {
    echo "ERROR: SQLSIM_SHMID_VALUE not set. We need to use this value to set autodriver."
    exit 1
}
test -n "$ODBCINI" || {
    echo "ERROR: ODBCINI not set. We need to use this value to set the odbc."
    exit 1
}

input_dir="$1"
output_dir="$2"

if [[ -z "$input_dir" || -z "$output_dir" ]]; then
    echo "please set \$1 and \$2 as input_dir and output_dir of fuzzing, respectively."
    exit 1
fi

export AFL_CUSTOM_MUTATOR_LIBRARY=/root/jingzhou_workspace/dfuzz-griffin/docker/common/bld_griffin/custom_mutator/libmerge_odbc_ver_dynamic.so
export AFL_DISABLE_TRIM=1
export AFL_CUSTOM_MUTATOR_ONLY=1
export SQLSIM_DSN_NAME=sqlserver2
export AFL_CRASH_EXITCODE=88
export SQLSIM_TIMEOUT_MS=1000
export AFL_FAST_CAL=1
export AFL_MAP_SIZE=8388608
export AFL_SHUFFLE_QUEUE=1
export AFL_NO_AFFINITY=1

export SQLSIM_POSTGRES_URI=postgres://postgres:mysecretpassword@172.17.0.1:5432/postgres
export LEGO_MAP_SIZE_DEFAULT_VALUE=1200000

gdb -ex "r" --args /root/jingzhou_workspace/dfuzz-griffin/docker/common/binaries/AFLplusplus_modified/afl-fuzz \
    -i "$input_dir" \
    -o "$output_dir" \
    -t 100000 \
    -- /root/jingzhou_workspace/dfuzz-griffin/docker/common/bld_griffin/autodriver_odbc_v5_aflpp sqlserver
