#!/bin/bash

trace_log="${SQLSIM_DAMENG_TRACE_LOG:-/workspace/logs/dameng_reset_trace.log}"
mkdir -p "$(dirname "$trace_log")"

trace() {
    printf '%s [pid=%s ppid=%s] [reset_lv2_qemu_mode] %s\n' \
        "$(date -u '+%Y-%m-%d %H:%M:%S.%3N')" "$$" "$PPID" "$*" >>"$trace_log"
}

kill_matching_processes() {
    local pattern="$1"
    local label="$2"
    local pids=()

    mapfile -t pids < <(pgrep -f "$pattern" || true)
    while ((${#pids[@]})); do
        trace "killing stale $label pids=${pids[*]}"
        kill -9 "${pids[@]}" 2>/dev/null || true
        sleep 0.5
        mapfile -t pids < <(pgrep -f "$pattern" || true)
    done
}

run_dminit_isolated() {
    env -i \
        HOME=/root \
        PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin \
        LD_LIBRARY_PATH=/opt/dmdbms/bin/ \
        SQLSIM_DAMENG_SYSDBA_PWD="${SQLSIM_DAMENG_SYSDBA_PWD:-Sysdba123}" \
        SQLSIM_DAMENG_SYSAUDITOR_PWD="${SQLSIM_DAMENG_SYSAUDITOR_PWD:-Sysaudit123}" \
        setsid bash -lc 'cd /opt/dmdbms/bin && ./dminit path=/dm/data SYSDBA_PWD="$SQLSIM_DAMENG_SYSDBA_PWD" SYSAUDITOR_PWD="$SQLSIM_DAMENG_SYSAUDITOR_PWD"'
}

trace "enter lock_held=${SQLSIM_DAMENG_RESET_LOCK_HELD:-0} pwd=$PWD"

if [[ -z "${SQLSIM_DAMENG_RESET_LOCK_HELD:-}" ]]; then
    exec 9>/tmp/dameng_reset.lock
    trace "waiting flock fd=9"
    flock 9
    export SQLSIM_DAMENG_RESET_LOCK_HELD=1
    trace "acquired flock fd=9"
fi

source /workspace/scripts/kill_samename_script.sh
trace "after kill_samename_script"

kill_matching_processes "/opt/dmdbms/bin/dmserver" "dmserver"
kill_matching_processes "/workspace/binaries/afl-qemu-trace" "afl-qemu-trace"

cd /opt/dmdbms/bin
trace "cwd=$(pwd) clearing /dm/data"
rm -rf /dm/data
rm -rf /dm/data/* /dm/data/.*
trace "running isolated dminit"
run_dminit_isolated >>"$trace_log" 2>&1
dminit_rc=$?
trace "dminit_rc=$dminit_rc dm_ini=$([[ -f /dm/data/DAMENG/dm.ini ]] && echo yes || echo no)"

trace "delegating to reset_lv1_qemu_mode.sh"
/workspace/scripts/reset_lv1_qemu_mode.sh
lv1_rc=$?
trace "leave lv1_rc=$lv1_rc dm_ini=$([[ -f /dm/data/DAMENG/dm.ini ]] && echo yes || echo no)"
exit "$lv1_rc"
