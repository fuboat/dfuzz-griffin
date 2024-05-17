#!/bin/bash

[[ -n $GRIFFIN_CONTAINER ]] || (echo "the script should run in griffin docker container."; exit 1) || exit 1 

export SQLSIM_POSTGRES_URI="postgres://postgres:mysecretpassword@172.17.0.1:5432/postgres?options=-c%20search_path%3Dmonetdb"
psql postgres://postgres:mysecretpassword@172.17.0.1:5432/postgres -c "create schema monetdb;" || true

export LD_LIBRARY_PATH=/root/bin_original/usr/local/lib/
export LEGO_MAP_SIZE_DEFAULT_VALUE=900000
