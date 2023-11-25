#!/bin/bash

pocfile="$1"

sqlstmts="$(cat "$pocfile" | sed '\A^.*\(/\*\|force_exit_all\|\*/\).*Ad')"
backtrace="$(cat "$pocfile" | grep "force_exit_all" | sed "s/\[force_exit_all\] //")"
topbt="$(cat "$pocfile" | grep "#0 " | sed "s/^.*#0 0x[0-9a-z]* (//" | sed 's/+.*$//')"

echo \
'**Describe the bug**
MonetDB server crashes in `'"$topbt"'`.

**To Reproduce**
```sql
'"$sqlstmts"'
```

**Backtrace of the Crash**
```c
'"$backtrace"'
```

**Software versions**
 - MonetDB version number: v11.47.11 (Jun2023-SP2)
 - OS and version: Ubuntu 20.04
 - From docker image monetdb/monetdb:Jun2023-SP2

An example of steps to reproduce in docker container (**write the poc into /tmp/test.sql first**):
```bash
docker container rm monetdb_test -f                                 # remove the old one
docker run -e MDB_DB_ADMIN_PASS=monetdb --name monetdb_test -itd monetdb/monetdb:Jun2023-SP2
                                                                    # start monetdb in docker
docker exec monetdb_test bash -c '"'"'echo -n -e "user=monetdb\npassword=monetdb\n" > /root/.monetdb'"'"'
                                                                    # set username and password
sleep 10                                                            # wait the server start
docker exec monetdb_test bash -c "grep '"'"'/usr/bin/[m]server5'"'"' /proc/*/cmdline -lR"
                                                                    # check the existence of mserver5 process
cat /tmp/test.sql | docker exec -i monetdb_test mclient monetdb     # run test case
docker exec monetdb_test bash -c "grep '"'"'/usr/bin/[m]server5'"'"' /proc/*/cmdline -lR" || { echo "[CRASH] Mserver5 process does NOT exist."; exit 1; }
                                                                    # check the existence of mserver5 process
echo "[INFO] Server normal."
```

It can also be reproduced on MonetDB Dec2023_root, self-compiled by `'"CC=clang-12 CXX=clang++-12 cmake /root/monetdb -DCMAKE_BUILD_TYPE=RelWithDebInfo"'`.

**Issue labeling**
bug
'
