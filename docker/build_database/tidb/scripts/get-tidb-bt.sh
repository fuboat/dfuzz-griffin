#!/bin/bash

dsn_name=tidbParallel
shell_folder=$(cd "$(dirname "$0")";pwd)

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

cd "$shell_folder"/../../../../
echo $(pwd)

for x in PoC/tidb-poc-pool/*
do
    ((echo -e -n "use fuck;\ngo\n"; cat "$x"; echo -e -n ";\ngo\n") | isql tidb -e -n -v) | grep "runtime error" && \
        docker logs tidb -n 1 | sed "s/.*stack=//" | sed "s/]$//">> /dev/shm/$(basename $x).bt
done