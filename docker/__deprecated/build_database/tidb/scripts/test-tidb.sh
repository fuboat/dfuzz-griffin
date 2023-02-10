#!/bin/bash

dsn_name=tidbParallel
shell_folder=$(cd "$(dirname "$0")";pwd)

cd "$shell_folder"/../../../../
echo $(pwd)

### step 1: reset
# clean old log files
rm -rf /dev/shm/*."$dsn_name".log.sql

# reset DBMS server
docker container restart tidb

# wait the server ready
while true
do
    (echo "SELECT 1" | isql "$dsn_name") && break
    sleep 1
done


### step 2: start fuzzing
for (( i=0; i<20; ++i ))
do
    timeout -m 1000000 ./build/odbc_any/extensions/sqlsmith_test.cpp.extension "$dsn_name" &
done
wait


### step 3: reset DBMS server again
# reset DBMS server
docker container restart tidb

# wait the server ready
while true
do
    echo "waiting the server finishing boot..."
    (echo "SELECT 1" | isql "$dsn_name") && break
    sleep 1
done


mkdir -p PoC/tidb-poc-pool
### step 4: collect bt information
cp /dev/shm/*."$dsn_name".log.sql PoC/tidb-poc-pool/
# for x in /dev/shm/*."$dsn_name".log.sql
# do 
#     echo "$x"
#     ((echo -e -n "use fuck;\ngo\n"; cat "$x"; echo -e -n ";\ngo\n") | isql "$dsn_name" -e -n -v) || \
#     (
#         cp "$x" PoC/tidb-poc-pool
#         # echo "bt" | docker exec -i dm gdb /opt/dmdbms/bin/dmserver /opt/dmdbms/bin/core > PoC/dm-poc-pool/$(basename "$x").bt
#         exit 1
#     ) || \
#     break
# done
