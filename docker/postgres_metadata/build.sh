#!/bin/bash

SCRIPT_DIR=$(dirname -- "$(readlink -f -- "$0")")

cd "$SCRIPT_DIR" || exit 1

# generate odbc.ini from odbc.template.ini

db_dir="$(pwd)/"
sed "s?{{db_dir}}?$db_dir?" <configs/odbc.template.ini >configs/odbc.ini

docker container rm postgres-for-metadata -f
docker run --name postgres-for-metadata -p 8888:5432 -e POSTGRES_PASSWORD=mysecretpassword -d postgres:15.1

export ODBCINI="$db_dir/configs/odbc.ini"

# while ! isql postgres -v < /dev/null; do
#     echo "Testing connection..." || true
#     # docker exec postgres-for-metadata psql --user=postgres -c "CREATE DATABASE x;" >> /tmp/fuck 2>> /tmp/fuck || true
#     psql postgres://postgres:mysecretpassword@127.0.0.1:8888/postgres -c "CREATE DATABASE x;" > /dev/null 2> /dev/null || true
#     sleep 1
# done

# echo "CREATE DATABASE x;" |  isql postgres

while ! psql postgres://postgres:mysecretpassword@127.0.0.1:8888/postgres < /dev/null >> /tmp/fuck 2>> /tmp/fuck
do
    echo "Testing connection..."
    sleep 1
done

psql postgres://postgres:mysecretpassword@127.0.0.1:8888/postgres -c "CREATE DATABASE x;" < /dev/null  >> /tmp/fuck 2>> /tmp/fuck