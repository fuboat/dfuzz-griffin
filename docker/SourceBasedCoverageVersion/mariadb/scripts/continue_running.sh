#!/bin/bash

port_to_use="$1"
exe_orig="$2"

while true; do

    timeout 10s /workspace/scripts/reset_lv1.sh "$@"

    while /root/bin_original/usr/local/mysql/bin/mariadb --port="$port_to_use" -h localhost -u root --protocol=tcp < /dev/null
    do
        echo "The server is healthy."
        sleep 30
    done

    echo "The server is unhealthy. Stop."

done