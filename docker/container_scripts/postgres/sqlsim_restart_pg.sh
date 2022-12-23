#!/bin/bash

port_to_use="$1"
exe_name=postgres_$port_to_use
exe_path=/root/out/"$exe_name"
data_dir="/root/out/pg_data_$port_to_use/"

restart_command() {
    cp /usr/local/pgsql/bin/postgres $exe_path
    killall -9 "$exe_name"
    rm -rf "$data_dir"/*
    mkdir -p "$data_dir"
    /root/bin_original/usr/local/pgsql/bin/initdb -D "$data_dir"
    sed -i 's/\\#statement\\_timeout = 0/statement\\_timeout = 10000/' "$data_dir"/postgresql.conf
    echo 'create database x' | "$exe_path" --single -D "$data_dir"
    "$exe_path" -D "$data_dir" -p "$port_to_use"
}

export LSAN_OPTIONS=detect_leaks=0

(
    if flock -n 200
        then 
        if ! timeout 1 /root/bin_original/usr/local/pgsql/bin/psql -c "DROP SCHEMA IF EXISTS public CASCADE;CREATE SCHEMA public;SET search_path TO public;" -d x -p "$port_to_use" --username=postgres
        then
            restart_command 200>&- &
            sleep 5
        else
            echo "The database seems ok. cancel restart operation."
        fi
    else
        echo "The restart script is already running"
    fi
) 200>/tmp/pg_$port_to_use.lock
