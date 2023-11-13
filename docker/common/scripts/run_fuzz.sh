#!/bin/bash

source /workspace/scripts/base_env.sh
source /workspace/scripts/env.sh

# AFL_AUTORESUME=1 SQLSIM_POSTGRES_URI=postgres://postgres:mysecretpassword@172.17.0.1:5432/postgres

export AFL_CUSTOM_MUTATOR_LIBRARY=${AFL_CUSTOM_MUTATOR_LIBRARY:-/workspace/bld_griffin/custom_mutator/libmerge_odbc_ver_dynamic.so}
export AFL_DISABLE_TRIM=1
export AFL_CUSTOM_MUTATOR_ONLY=1
export SQLSIM_DSN_NAME=dsnForMutator
export AFL_CRASH_EXITCODE=88
export SQLSIM_TIMEOUT_MS=${SQLSIM_TIMEOUT_MS:-1000}
export AFL_FAST_CAL=1
export AFL_MAP_SIZE=8388608
export SQLSIM_FUZZ_DSN_TARGET=${SQLSIM_FUZZ_DSN_TARGET:-dsnForFuzzer}

if [[ -z "$NO_AFL_SHUFFLE_QUEUE" ]]
then
    export AFL_SHUFFLE_QUEUE=1
fi

export AFL_NO_AFFINITY=1
if [[ -z "$SQLSIM_AFL_MASTER_SLAVE_SETTING" ]]
then
    export SQLSIM_AFL_MASTER_SLAVE_SETTING="-M default"
fi

$GRIFFIN_AFLPP_PATH/afl-fuzz \
-i $GRIFFIN_INPUT_PATH \
-o $GRIFFIN_OUTPUT_PATH \
-t 100000 \
$SQLSIM_AFL_MASTER_SLAVE_SETTING \
-- /workspace/bld_griffin/autodriver_odbc_v5_aflpp "$SQLSIM_FUZZ_DSN_TARGET"
