#!/bin/bash

#### remember to load necessary config.
#### for example:

## source docker/mysql_metadata/build.sh
## source docker/mysql_metadata/host_scripts/_metadata_info_calc.sh

export SQLSIM_DEBUG_LEVEL=1
export SQLSIM_TIMEOUT_MS=10000
export SQLSIM_METADATA_PERSISTENT=1

for x in /mnt/jingzhou_workspace/sqlsim/input-set/mysql-old/*
do
    /root/jingzhou_workspace/dfuzz-griffin/docker/common/bld_griffin/autodriver_odbc_v5_aflpp mysql < "$x";
done
