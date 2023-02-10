#!/bin/bash

shell_folder=$(cd "$(dirname "$0")";pwd)

cd "$shell_folder"/../../../../
echo $(pwd)

### step 1: reset
# clean old log files
rm -rf /dev/shm/*.log.sql

# reset DBMS server
docker container restart dm

# wait the server ready
while true
do
    (echo "SELECT 1" | isql dmParallel) && break
    sleep 1
done


### step 2: start fuzzing
for (( i=0; i<20; ++i ))
do
    timeout -m 1000000 ./build/odbc_any/extensions/sqlsmith_test.cpp.extension dmParallel &
done
wait


### step 3: reset DBMS server again
# reset DBMS server
docker container restart dm

# wait the server ready
while true
do
    echo "waiting the server finishing boot..."
    (echo "SELECT 1" | isql dmParallel) && break
    sleep 1
done


mkdir -p PoC/dm-poc-pool
### step 4: collect bt information
for x in /dev/shm/*.log.sql
do 
    (echo -e "set schema TEST;\n"; cat "$x"; echo ";") | isql dmParallel -e -n -v
    (echo "SELECT 1" | isql dmParallel) || \
    (
        cp "$x" PoC/dm-poc-pool
        echo "bt" | docker exec -i dm gdb /opt/dmdbms/bin/dmserver /opt/dmdbms/bin/core > PoC/dm-poc-pool/$(basename "$x").bt
        exit 1
    ) || \
    break
done
