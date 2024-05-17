#!/bin/bash

/workspace/scripts/reset_lv1.sh "$@"

port_to_use="$1"
exe_orig="$2"

echo "CREATE TABLE x (x INT);" | /root/bin_original/usr/local/mysql/bin/mariadb --port="$port_to_use" -h localhost -u root --protocol=tcp mysql
