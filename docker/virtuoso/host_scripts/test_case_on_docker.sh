#!/bin/bash

docker container rm virtdb_test -f
# docker run --name virtdb_test -itd --env DBA_PASSWORD=dba openlink/virtuoso-opensource-7:7.2.11 # start virtuoso through docker
docker run --name virtdb_test -itd --env DBA_PASSWORD=dba pkleef/virtuoso-opensource-7 # start virtuoso through docker
sleep 10 # wait the server starting
echo "SELECT 1;" | docker exec -i virtdb_test isql 1111 dba # check whether the simple query works
docker exec -i virtdb_test isql 1111 dba
