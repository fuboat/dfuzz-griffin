#!/bin/bash

docker container rm postgres-test -f
docker run --name postgres-test -p 5433:5432 -e POSTGRES_PASSWORD=mysecretpassword -d postgres:15.2
sleep 5
docker exec -i postgres-test psql --user=postgres
