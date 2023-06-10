#!/bin/bash

[[ -n $GRIFFIN_CONTAINER ]] || (echo "the script should run in griffin docker container."; exit 1) || exit 1 

export AFL_PRELOAD=/root/firebird_aflpp/gen/Release/firebird/lib/libgds.so
export AFL_TARGET_ENV="LD_LIBRARY_PATH='/root/firebird_aflpp/gen/Release/firebird/lib/'"

export SQLSIM_CLEAN_ENV_MUTATOR='LD_LIBRARY_PATH LD_PRELOAD'
export SQLSIM_CLEAN_ENV_DRIVER='LD_PRELOAD'
export SQLSIM_DISABLE_INTERNAL_SHM=1

ln -s /root/firebird_aflpp/gen/Release/firebird/lib/libfbclient.so /root/firebird_aflpp/gen/Release/firebird/lib/libgds.so

# LD_LIBRARY_PATH='/root/firebird_aflpp/gen/Release/firebird/lib/' LD_PRELOAD=/workspace/bld_griffin_dynamic/libsqlsim.so:/root/firebird_aflpp/gen/Release/firebird/lib/libgds.so /workspace/bld_griffin_dynamic/autodriver_odbc_v5_aflpp dsnForFuzzer