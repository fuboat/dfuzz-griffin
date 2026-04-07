#!/bin/bash

[[ -n $GRIFFIN_CONTAINER ]] || (echo "the script should run in griffin docker container."; exit 1) || exit 1 

export SQLSIM_POSTGRES_URI="postgres://postgres:mysecretpassword@172.17.0.1:5432/postgres?options=-c%20search_path%3Dmonetdb"
psql postgres://postgres:mysecretpassword@172.17.0.1:5432/postgres -c "create schema monetdb;" || true

# Keep the fuzz target process on the original MonetDB driver dependency tree.
# Reset scripts launch the AFL++ instrumented server with their own explicit
# LD_LIBRARY_PATH, so exposing AFL++ libs here only causes the target to load
# instrumented dependencies after forkserver start.
export LD_LIBRARY_PATH=/root/bin_original/usr/local/lib/:/root/bin_original/usr/local/lib/monetdb5:${LD_LIBRARY_PATH:-}
export LEGO_MAP_SIZE_DEFAULT_VALUE=900000
