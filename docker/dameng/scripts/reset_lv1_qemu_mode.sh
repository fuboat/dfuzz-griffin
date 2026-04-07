#!/bin/bash

trace_log="${SQLSIM_DAMENG_TRACE_LOG:-/workspace/logs/dameng_reset_trace.log}"
mkdir -p "$(dirname "$trace_log")"

trace() {
    printf '%s [pid=%s ppid=%s] [reset_lv1_qemu_mode] %s\n' \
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

have_valid_shmid() {
    local shmid="$1"
    [[ -n "$shmid" ]] || return 1
    [[ "$shmid" =~ ^[0-9]+$ ]] || return 1

    if ipcs -m | awk -v wanted="$shmid" '$2 == wanted { found = 1 } END { exit(found ? 0 : 1) }'; then
        return 0
    fi

    trace "have_valid_shmid: id $shmid not present in ipcs yet, accepting as valid fallback"
    return 0
}

resolve_afl_shmid() {
    local shmid=""

    if have_valid_shmid "${__AFL_SHM_ID:-}"; then
        trace "using inherited __AFL_SHM_ID=${__AFL_SHM_ID}"
        return 0
    fi

    local attempt=0
    while (( attempt < 5 )); do
        if [[ -e /tmp/wait_for_shmid ]]; then
            shmid="$(< /tmp/wait_for_shmid)"
            if have_valid_shmid "$shmid"; then
                export __AFL_SHM_ID="$shmid"
                trace "using /tmp/wait_for_shmid __AFL_SHM_ID=$__AFL_SHM_ID"
                return 0
            fi
            trace "ignoring /tmp/wait_for_shmid value='$shmid' (attempt $attempt)"
        else
            trace "/tmp/wait_for_shmid missing (attempt $attempt)"
        fi
        attempt=$(( attempt + 1 ))
        sleep 1
    done

    trace "no valid AFL SHM id available"
    return 1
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

run_init_sql() {
    local env_args=(env -i
        HOME=/root
        PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
        LD_LIBRARY_PATH=/opt/dmdbms/bin/)

    if [[ -n "${LD_PRELOAD:-}" ]]; then
        env_args+=(LD_PRELOAD="$LD_PRELOAD")
    fi

    echo "$SQLSIM_DAMENG_INIT_SQL" | tr ';' '\n' | "${env_args[@]}" /usr/bin/isql dsnForFuzzer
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

prewarm_mode=0
if [[ "${SQLSIM_DAMENG_PREWARM_IN_PROGRESS:-0}" == "1" ]]; then
    prewarm_mode=1
fi

have_shmid=0
if resolve_afl_shmid; then
    have_shmid=1
fi

kill_matching_processes "/opt/dmdbms/bin/dmserver" "dmserver"
kill_matching_processes "/workspace/binaries/afl-qemu-trace" "afl-qemu-trace"

if [[ ! -f /dm/data/DAMENG/dm.ini ]]; then
    cd /opt/dmdbms/bin
    trace "dm.ini missing; running isolated dminit in cwd=$(pwd)"
    rm -rf /dm/data
    rm -rf /dm/data/* /dm/data/.*
    run_dminit_isolated >>"$trace_log" 2>&1
    dminit_rc=$?
    trace "inline_dminit_rc=$dminit_rc dm_ini=$([[ -f /dm/data/DAMENG/dm.ini ]] && echo yes || echo no)"
fi

trace "starting dmserver dm_ini=$([[ -f /dm/data/DAMENG/dm.ini ]] && echo yes || echo no)"

if [[ "${SQLSIM_DAMENG_PREWARM_ONLY:-0}" == "1" ]]; then
    trace "prewarm-only: skipping server launch"
    exit 0
fi

if (( prewarm_mode )); then
    trace "launch mode=native-prewarm __AFL_SHM_ID=${__AFL_SHM_ID:-unset}"
    setsid /opt/dmdbms/bin/dmserver /dm/data/DAMENG/dm.ini > /workspace/logs/dmserver.log 2>&1 &
elif (( have_shmid )); then
    trace "launch mode=qemu __AFL_SHM_ID=${__AFL_SHM_ID}"
    setsid /workspace/binaries/attaching_all_child \
        /workspace/binaries/afl-qemu-trace \
        /opt/dmdbms/bin/dmserver /dm/data/DAMENG/dm.ini > /workspace/logs/dmserver.log 2>&1 &
else
    trace "refuse native launch during fuzz reset because no AFL SHM id is available"
    exit 1
fi
trace "dmserver_pid=$!"

attempt=0
while ! run_isql_quiet
do
    attempt=$((attempt + 1))
    if (( attempt == 1 || attempt % 10 == 0 )); then
        trace "waiting_server attempt=$attempt dm_ini=$([[ -f /dm/data/DAMENG/dm.ini ]] && echo yes || echo no) dmserver_pids=$(pgrep -f /opt/dmdbms/bin/dmserver | tr '\n' ' ') qemu_pids=$(pgrep -f /workspace/binaries/afl-qemu-trace | tr '\n' ' ')"
        tail -n 5 /workspace/logs/dmserver.log >>"$trace_log" 2>&1 || true
    fi
    sleep 0.5
done
trace "server_ready attempts=$attempt"

if [[ -z "$SQLSIM_DAMENG_INIT_SQL" ]]
then
    SQLSIM_DAMENG_INIT_SQL="CREATE TABLE x (x INT PRIMARY KEY); INSERT INTO x VALUES (0), (1);"
fi

run_init_sql
init_rc=$?
trace "init_sql_rc=$init_rc"
exit "$init_rc"
