#!/bin/bash

docker container rm monetdb_test -f                                 # remove the old one
docker run -e MDB_DB_ADMIN_PASS=monetdb --name monetdb_test -itd monetdb/monetdb:Jun2023-SP2
                                                                    # start monetdb in docker
docker exec monetdb_test bash -c 'echo -n -e "user=monetdb\npassword=monetdb\n" > /root/.monetdb'
                                                                    # set username and password
while ! echo "SELECT 1;" | docker exec -i monetdb_test mclient monetdb; do
                                                                    # check whether the simple query works
    echo "Waiting the server starting..."
    sleep 0.5
done
docker exec monetdb_test bash -c "grep '/usr/bin/[m]server5' /proc/*/cmdline -lR"
docker exec -i monetdb_test mclient monetdb                         # run test case
docker exec monetdb_test bash -c "grep '/usr/bin/[m]server5' /proc/*/cmdline -lR" || { echo "[CRASH] Mserver5 process does NOT exist."; exit 1; }
echo "[INFO] Server normal."