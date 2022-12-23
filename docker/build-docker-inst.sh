#!/bin/bash
# hint for .odbc.ini

# MonetDB, port=50000,username/password=monetdb, database=monetdb
docker run -d --name monetdb-server -e 'MONET_DATABASE=monetdb' -e 'MONETDB_PASSWORD=monetdb' -p 50000:50000 topaztechnology/monetdb:latest

# Percona, port=3306
# [percona]
docker run -d --name percona-server \
           -e MYSQL_ROOT_PASSWORD="root" \
           -p 3306:3306 percona:latest

#ClickHouse, port=8123, database=default, databaseAdmin=system
# [clickhouse], [clickhouse admin]
docker run -d --name clickhouse-server --ulimit nofile=262144:262144 -p 8123:8123 yandex/clickhouse-server

#FireBird, port=3050, username/password=firebird/firbird, admin/password=sysdba/sysdba
# [firebird], [firebird admin]
docker run -d --name firebird-server -e FIREBIRD_DATABASE=firebird -e FIREBIRD_USER=firebird -e FIREBIRD_PASSWORD=firebird -e ISC_PASSWORD=sysdba -p 3050:3050 jacobalberty/firebird:latest

docker run -itd --name sql-server -e 'ACCEPT_EULA=Y' -e 'MSSQL_SA_PASSWORD=<YourStrong!Passw0rd>' -p 1433:1433 sql-server:latest

docker run -itd -p 5236:5236 --name dm8_01 dm8:v01 /bin/bash /startDm.sh
docker run -itd -p 5237:5236 --name dm8_02 dm8:v01 /bin/bash /startDm.sh
docker run -itd -p 5238:5236 --name dm8_03 dm8:v01 /bin/bash /startDm.sh
docker run -itd -p 5239:5236 --name dm8_04 dm8:v01 /bin/bash /startDm.sh
docker run -itd -p 5240:5236 --name dm8_05 dm8:v01 /bin/bash /startDm.sh
docker run -itd -p 5241:5236 --name dm8_06 dm8:v01 /bin/bash /startDm.sh
docker run -itd -p 5242:5236 --name dm8_07 dm8:v01 /bin/bash /startDm.sh
