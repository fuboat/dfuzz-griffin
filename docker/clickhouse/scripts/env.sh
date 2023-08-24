#!/bin/bash

[[ -n $GRIFFIN_CONTAINER ]] || (echo "the script should run in griffin docker container."; exit 1) || exit 1 

export SQLSIM_POSTGRES_URI="postgres://postgres:mysecretpassword@172.17.0.1:5432/postgres?options=-c%20search_path%3Dclickhouse"
psql postgres://postgres:mysecretpassword@172.17.0.1:5432/postgres -c "create schema clickhouse;" || true

# export LEGO_MAP_SIZE_DEFAULT_VALUE=8388608
# export LEGO_MAP_SIZE_DEFAULT_VALUE=300000
export LEGO_MAP_SIZE_DEFAULT_VALUE=5100000