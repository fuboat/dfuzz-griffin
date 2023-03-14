#!/bin/bash

set -e

SCRIPT_DIR=$(dirname -- "$(readlink -f -- "$0")")

cd "$SCRIPT_DIR" || exit 1

# download odbc
mkdir -p binaries
cd binaries || exit 1

if [ ! -e libduckdb_odbc.so ]; then
    wget https://github.com/duckdb/duckdb/releases/download/v0.7.1/duckdb_odbc-linux-amd64.zip
    unzip duckdb_odbc-linux-amd64.zip
fi

driver_path="$(pwd)/libduckdb_odbc.so"

cd .. || exit 1

# generate odbc.ini from odbc.template.ini
sed "s?{{driver_path}}?$driver_path?" <configs/odbc.template.ini >configs/odbc.ini
