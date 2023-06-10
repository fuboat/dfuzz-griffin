#!/bin/bash

[[ -n $GRIFFIN_CONTAINER ]] || (echo "the script should run in griffin docker container."; exit 1) || exit 1 
export SQLSIM_POSTGRES_URI="postgres://postgres:mysecretpassword@172.17.0.1:5432/postgres?options=-c%20search_path%3Dgriddb"
psql postgres://postgres:mysecretpassword@172.17.0.1:5432/postgres -c "create schema griddb;" || true

export SQLSIM_DISABLE_INTERNAL_SHM=1
export LD_LIBRARY_PATH=/workspace/bld_griffin_dynamic/

if ! test -L /workspace/bld_griffin
then
    ## ignore the bld_griffin dir.
    mv /workspace/bld_griffin /workspace/bld_griffin_backup
    ln -s /workspace/bld_griffin_dynamic /workspace/bld_griffin
fi