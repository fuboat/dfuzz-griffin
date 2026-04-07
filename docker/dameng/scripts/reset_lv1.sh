#!/bin/bash

kill_matching_processes() {
    local pattern="$1"
    local pids=()

    mapfile -t pids < <(pgrep -f "$pattern" || true)
    while ((${#pids[@]})); do
        kill -9 "${pids[@]}" 2>/dev/null || true
        sleep 0.5
        mapfile -t pids < <(pgrep -f "$pattern" || true)
    done
}

run_isql_quiet() {
    local env_args=(env -i
        HOME=/root
        PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
        LD_LIBRARY_PATH=/opt/dmdbms/bin/)

    if [[ -n "${LD_PRELOAD:-}" ]]; then
        env_args+=(LD_PRELOAD="$LD_PRELOAD")
    fi

    timeout 2s "${env_args[@]}" /usr/bin/isql dsnForFuzzer < /dev/null > /dev/null 2> /dev/null
}

if [[ -z "${SQLSIM_DAMENG_RESET_LOCK_HELD:-}" ]]; then
    exec 9>/tmp/dameng_reset.lock
    flock 9
    export SQLSIM_DAMENG_RESET_LOCK_HELD=1
fi

source /workspace/scripts/kill_samename_script.sh

kill_matching_processes "/opt/dmdbms/bin/dmserver"
kill_matching_processes "/workspace/binaries/afl-qemu-trace"

setsid /opt/dmdbms/bin/dmserver /dm/data/DAMENG/dm.ini > /workspace/logs/dmserver.log 2>&1 &

while ! run_isql_quiet
do
    echo "Waiting server starting ..."
    sleep 0.5
done
