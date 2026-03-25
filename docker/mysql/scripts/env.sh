#!/bin/bash

[[ -n $GRIFFIN_CONTAINER ]] || (echo "the script should run in griffin docker container."; exit 1) || exit 1 
export SQLSIM_POSTGRES_URI="postgres://postgres:mysecretpassword@172.17.0.1:5432/postgres?options=-c%20search_path%3Dmysql"
psql postgres://postgres:mysecretpassword@172.17.0.1:5432/postgres -c "create schema mysql;" || true

probe_mysqld_afl_map_size() {
    local target="${SQLSIM_MYSQL_MAP_SIZE_PROBE_TARGET:-/usr/local/mysql/bin/mysqld}"
    local timeout_s="${SQLSIM_MYSQL_MAP_SIZE_PROBE_TIMEOUT_S:-10}"
    local probe_output=""
    local map_size=""
    local final_loc=""

    [[ -x "$target" ]] || return 1

    probe_output="$(timeout "${timeout_s}s" env AFL_DEBUG=1 __AFL_SHM_ID=1234 "$target" --help 2>&1 || true)"
    map_size="$(printf '%s\n' "$probe_output" | sed -n 's/.*AFL_MAP_SIZE to \([0-9][0-9]*\).*/\1/p' | tail -n 1)"
    if [[ -n "$map_size" ]]
    then
        printf '%s\n' "$map_size"
        return 0
    fi

    final_loc="$(printf '%s\n' "$probe_output" | sed -n 's/.*__afl_final_loc = \([0-9][0-9]*\).*/\1/p' | tail -n 1)"
    if [[ -n "$final_loc" ]]
    then
        printf '%s\n' "$((final_loc + 1))"
        return 0
    fi

    return 1
}

if [[ -n "${LEGO_MAP_SIZE_DEFAULT_VALUE:-}" ]]
then
    echo "Using caller-provided LEGO_MAP_SIZE_DEFAULT_VALUE=$LEGO_MAP_SIZE_DEFAULT_VALUE"
else
    fallback_map_size="${SQLSIM_MYSQL_MAP_SIZE_FALLBACK:-1500000}"
    if detected_map_size="$(probe_mysqld_afl_map_size)"
    then
        export LEGO_MAP_SIZE_DEFAULT_VALUE="$detected_map_size"
        echo "Detected LEGO_MAP_SIZE_DEFAULT_VALUE=$LEGO_MAP_SIZE_DEFAULT_VALUE from /usr/local/mysql/bin/mysqld"
    else
        export LEGO_MAP_SIZE_DEFAULT_VALUE="$fallback_map_size"
        echo "Failed to detect AFL map size from /usr/local/mysql/bin/mysqld; fallback to LEGO_MAP_SIZE_DEFAULT_VALUE=$LEGO_MAP_SIZE_DEFAULT_VALUE" >&2
    fi
fi

isql dsnForMutator < /dev/null > /dev/null || true
export LD_PRELOAD=/workspace/libraries/libmyodbc8a.so
export SQLSIM_AFL_LOOP_COUNT=1000
