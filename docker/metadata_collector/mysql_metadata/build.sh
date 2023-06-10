#!/bin/bash

SCRIPT_DIR=$(dirname -- "$(readlink -f -- "$0")")

cd "$SCRIPT_DIR" || exit 1

## Generate odbc.ini from odbc.template.ini

db_dir="$(pwd)/"
sed "s?{{db_dir}}?$db_dir?" <configs/odbc.template.ini >configs/odbc.ini

export ODBCINI="$db_dir/configs/odbc.ini"

## Create docker instance

docker container rm mysql-for-metadata -f
docker run -m 40G \
--cpus=10 \
--name mysql-for-metadata -p 3306:3306 \
--log-opt max-size=50m \
-e MYSQL_ROOT_PASSWORD="123456" \
-d mysql:8.0.33

## Testing connection

while ! isql mysql < /dev/null
do
    echo "Testing connection..."
    sleep 1
done
