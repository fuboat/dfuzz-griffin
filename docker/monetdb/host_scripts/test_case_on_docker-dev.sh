#!/bin/bash

docker container rm monetdb_test-dev -f
docker run -e MDB_DB_ADMIN_PASS=monetdb --name monetdb_test-dev -itd monetdb/dev-builds:default
docker exec monetdb_test-dev bash -c 'echo -n -e "user=monetdb\npassword=monetdb\n" > /root/.monetdb'
while ! echo "SELECT 1;" | docker exec -i monetdb_test-dev mclient monetdb; do
    echo "Waiting the server starting..."
    sleep 0.5
done
docker exec monetdb_test-dev bash -c "grep '[m]server5' /proc/*/cmdline -lR"
timeout 5s docker exec -i monetdb_test-dev mclient monetdb                         # run test case
docker exec monetdb_test-dev bash -c "grep '[m]server5' /proc/*/cmdline -lR" || { echo "[CRASH] Mserver5 process does NOT exist."; exit 1; }
echo "[INFO] Server normal."
