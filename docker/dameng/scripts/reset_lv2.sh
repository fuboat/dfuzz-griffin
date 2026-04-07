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

if [[ -z "${SQLSIM_DAMENG_RESET_LOCK_HELD:-}" ]]; then
    exec 9>/tmp/dameng_reset.lock
    flock 9
    export SQLSIM_DAMENG_RESET_LOCK_HELD=1
fi

source /workspace/scripts/kill_samename_script.sh

kill_matching_processes "/opt/dmdbms/bin/dmserver"
kill_matching_processes "/workspace/binaries/afl-qemu-trace"

cd /opt/dmdbms/bin
rm -rf /dm/data
rm -rf /dm/data/* /dm/data/.*
./dminit path=/dm/data \
  SYSDBA_PWD="${SQLSIM_DAMENG_SYSDBA_PWD:-Sysdba123}" \
  SYSAUDITOR_PWD="${SQLSIM_DAMENG_SYSAUDITOR_PWD:-Sysaudit123}"

/workspace/scripts/reset_lv1.sh
