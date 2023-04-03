#!/bin/bash

SCRIPT_DIR=$(dirname -- "$(readlink -f -- "$0")")

cd "$SCRIPT_DIR" || exit 1

## Generate odbc.ini from odbc.template.ini

db_dir="$(pwd)/"
sed "s?{{db_dir}}?$db_dir?" <configs/odbc.template.ini >configs/odbc.ini

export ODBCINI="$db_dir/configs/odbc.ini"
