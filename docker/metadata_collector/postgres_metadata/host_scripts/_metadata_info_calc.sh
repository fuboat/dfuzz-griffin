#!/bin/bash

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"

export SQLSIM_POSTGRES_URI="postgres://postgres:mysecretpassword@172.17.0.1:5432/postgres?options=-c%20search_path%3Dpostgres"
export ODBCINI="$SCRIPT_DIR/../configs/odbc.ini"

psql postgres://postgres:mysecretpassword@172.17.0.1:5432/postgres -c "create schema postgres;"