#!/bin/bash

docker container rm virtdb_test-dev -f
# docker run --name virtdb_test-dev -itd --env DBA_PASSWORD=dba openlink/virtuoso-opensource-7:7.2.11 # start virtuoso through docker
docker run --name virtdb_test-dev -itd --env DBA_PASSWORD=dba vos-reference:latest # start virtuoso through docker
# wait the server starting
while ! echo "SELECT 1;" | docker exec -i virtdb_test-dev isql 1111 dba > /dev/null 2>&1; do
    echo "Waiting the server starting..."
    sleep 1
done
docker exec -i virtdb_test-dev isql 1111 dba
