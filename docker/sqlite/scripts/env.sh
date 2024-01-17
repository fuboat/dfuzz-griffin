#!/bin/bash

[[ -n $GRIFFIN_CONTAINER ]] || (echo "the script should run in griffin docker container."; exit 1) || exit 1 
export SQLSIM_POSTGRES_URI="postgres://postgres:mysecretpassword@172.17.0.1:5432/postgres?options=-c%20search_path%3Dsqlite"
psql postgres://postgres:mysecretpassword@172.17.0.1:5432/postgres -c "create schema sqlite;" || true

export LEGO_MAP_SIZE_DEFAULT_VALUE=60000
export SQLSIM_DISABLE_INTERNAL_SHM=1
export AFL_TARGET_ENV="LD_PRELOAD='/workspace/bld_griffin_dynamic/libsqlsim.so:/root/bin_aflpp/usr/local/lib/libsqlite3.so:/workspace/bld_griffin_dynamic/custom_mutator/reset_plugins/libsqlite_plugin.so'"

rm -rf /workspace/bld_griffin
ln -s /workspace/bld_griffin_dynamic /workspace/bld_griffin
