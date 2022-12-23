#!/bin/bash

port_to_use="$1"
exe_name=postgres_$port_to_use

(
    if flock -n 200
    then
        killall -9 "$exe_name"
    else
        echo "The restart script is already running"
    fi
) 200>/tmp/pg_$port_to_use.lock
