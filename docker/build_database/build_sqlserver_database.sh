#!/bin/bash

docker build -t sql-server ./sqlserver-hack/mssql-docker-zfs/
docker run --cpus=20 -m 60G -d --name sqlserver-container -e 'ACCEPT_EULA=Y' -e 'MSSQL_SA_PASSWORD=<YourStrong!Passw0rd>' -p 1433:1433 sql-server
