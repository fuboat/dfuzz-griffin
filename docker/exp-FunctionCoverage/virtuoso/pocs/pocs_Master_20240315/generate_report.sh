#!/bin/bash

pocfile="$1"

sqlstmts="$(cat "$pocfile" | sed '\A^.*\(/\*\|force_exit_all\|\*/\).*Ad')"
backtrace="$(cat "$pocfile" | grep "force_exit_all" | sed "s/\[force_exit_all\] //")"
topbt="$(cat "$pocfile" | grep "#0 " | sed "s/^.*#0 0x[0-9a-z]* (//" | sed 's/+.*$//')"

echo "$sqlstmts" > /tmp/test.sql

echo \
'Fuzzer: Virtuoso 7.2.12 crashed at `'"$topbt"'`.
It can also be reproduced with Version 7.2.13-dev.3239-pthreads as of Mar 17 2024 (da40b02).

PoC:
```SQL
'"$sqlstmts"'
```

backtrace:
```c
'"$backtrace"'
```

ways to reproduce (write poc to the file '/tmp/test.sql' first):
```bash
# remove the old one
docker container rm virtdb_test -f
# start virtuoso through docker
docker run --name virtdb_test -itd --env DBA_PASSWORD=dba  pkleef/virtuoso-opensource-7
# wait the server starting
while ! echo "SELECT 1;" | docker exec -i virtdb_test-dev isql 1111 dba > /dev/null 2>&1; do
    echo "Waiting the server starting..."
    sleep 1
done
# run the poc
cat /tmp/test.sql | docker exec -i virtdb_test isql 1111 dba
```
'
