#!/bin/bash

[[ -n $GRIFFIN_CONTAINER ]] || (echo "the script should run in griffin docker container."; exit 1) || exit 1 
export SQLSIM_POSTGRES_URI="postgres://postgres:mysecretpassword@172.17.0.1:5432/postgres?options=-c%20search_path%3Dduckdb"
psql postgres://postgres:mysecretpassword@172.17.0.1:5432/postgres -c "create schema duckdb;" || true

### /*** TODO ***/ 
### Experimental: enable inst ratio = 10.
# export LEGO_MAP_SIZE_DEFAULT_VALUE=150000
# export AFL_INST_RATIO=10

export LEGO_MAP_SIZE_DEFAULT_VALUE=1500000
export SQLSIM_DISABLE_INTERNAL_SHM=1
export AFL_TARGET_ENV="N_DUCKDB_CLIENT='100' TARGET_DSN_NAME='dsnForFuzzerTarget' LD_PRELOAD='/workspace/bld_griffin_dynamic/libsqlsim.so:/root/bld_aflpp/tools/odbc/libduckdb_odbc.so:/workspace/bld_griffin_dynamic/custom_mutator/reset_plugins/libduckdb_plugin.so'"
# export AFL_TARGET_ENV="N_DUCKDB_CLIENT='100' TARGET_DSN_NAME='dsnForFuzzerTarget' LD_PRELOAD='/lib/x86_64-linux-gnu/libasan.so.5:/workspace/bld_griffin_dynamic/libsqlsim.so:/root/bld_aflpp/tools/odbc/libduckdb_odbc.so:/workspace/bld_griffin_dynamic/custom_mutator/reset_plugins/libduckdb_plugin.so'"

# N_DUCKDB_CLIENT=100 TARGET_DSN_NAME=dsnForFuzzer \
# LD_PRELOAD=/lib/x86_64-linux-gnu/libasan.so.5:/workspace/bld_griffin_dynamic/libsqlsim.so:/root/bld_aflpp/tools/odbc/libduckdb_odbc.so true
# /workspace/bld_griffin_dynamic/autodriver_odbc_v5_aflpp dsnForFuzzer

# false && \
# gdb \
# -ex "set environment SQLSIM_DEBUG=1" \
# -ex "set env SQLSIM_DEBUG_LEVEL=5" \
# -ex "set env N_DUCKDB_CLIENT=100" \
# -ex "set env TARGET_DSN_NAME=dsnForFuzzer" \
# -ex "set env LD_PRELOAD=/lib/x86_64-linux-gnu/libasan.so.5:/workspace/bld_griffin_dynamic/libsqlsim.so:/workspace/bld_griffin_dynamic/custom_mutator/reset_plugins/libduckdb_plugin.so:/root/bld_aflpp/tools/odbc/libduckdb_odbc.so" \
# -ex r \
# --args /workspace/bld_griffin_dynamic/autodriver_odbc_v5_aflpp dsnForFuzzer
