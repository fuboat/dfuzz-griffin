#!/bin/bash

set -euo pipefail

trace_log="${STARROCKS_RESET_TRACE_LOG:-/workspace/logs/starrocks_reset_trace.log}"
mkdir -p "$(dirname "${trace_log}")"

trace() {
  printf '%s [pid=%s ppid=%s] [starrocks-reset-lv1] %s\n' \
    "$(date -u '+%Y-%m-%d %H:%M:%S.%3N')" "$$" "$PPID" "$*" >>"${trace_log}"
}

kill_matching_processes() {
  local pattern="$1"
  local label="$2"
  local pids=()

  mapfile -t pids < <(pgrep -f "$pattern" || true)
  while ((${#pids[@]})); do
    trace "killing stale ${label} pids=${pids[*]}"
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

  trace "shmid=${shmid} not listed in ipcs yet; accepting numeric fallback"
  return 0
}

read_shmid_from_proc_env() {
  local pid="$1"
  local shmid=""

  [[ -n "${pid}" ]] || return 1
  [[ -r "/proc/${pid}/environ" ]] || return 1

  shmid="$(tr '\0' '\n' < "/proc/${pid}/environ" | sed -n 's/^__AFL_SHM_ID=//p' | head -n 1 || true)"
  if have_valid_shmid "${shmid}"; then
    printf '%s\n' "${shmid}"
    return 0
  fi
  return 1
}

discover_shmid_from_running_jobs() {
  local pid=""
  local shmid=""

  while IFS= read -r pid; do
    [[ -n "${pid}" ]] || continue
    shmid="$(read_shmid_from_proc_env "${pid}" || true)"
    if have_valid_shmid "${shmid}"; then
      printf '%s\n' "${shmid}"
      return 0
    fi
  done < <(pgrep -f '/workspace/bld_griffin/autodriver_odbc_v5_aflpp|/workspace/binaries/AFLplusplus_modified/.*/afl-fuzz' || true)

  return 1
}

resolve_afl_shmid() {
  local shmid=""

  if [[ -r /tmp/wait_for_shmid ]]; then
    shmid="$(tr -d '[:space:]' < /tmp/wait_for_shmid)"
    if have_valid_shmid "$shmid"; then
      if [[ -n "${__AFL_SHM_ID:-}" && "${__AFL_SHM_ID}" != "$shmid" ]]; then
        trace "overriding inherited __AFL_SHM_ID=${__AFL_SHM_ID} with /tmp/wait_for_shmid=${shmid}"
      fi
      export __AFL_SHM_ID="$shmid"
      trace "using /tmp/wait_for_shmid __AFL_SHM_ID=${__AFL_SHM_ID}"
      return 0
    fi
    trace "ignoring invalid initial /tmp/wait_for_shmid value='${shmid}'"
  fi

  if have_valid_shmid "${__AFL_SHM_ID:-}"; then
    trace "using inherited __AFL_SHM_ID=${__AFL_SHM_ID}"
    return 0
  fi

  shmid="$(discover_shmid_from_running_jobs || true)"
  if have_valid_shmid "${shmid}"; then
    export __AFL_SHM_ID="${shmid}"
    trace "using discovered __AFL_SHM_ID=${__AFL_SHM_ID} from running jobs"
    return 0
  fi

  local attempt=0
  while ((attempt < 20)); do
    if [[ -r /tmp/wait_for_shmid ]]; then
      shmid="$(tr -d '[:space:]' < /tmp/wait_for_shmid)"
      if have_valid_shmid "$shmid"; then
        export __AFL_SHM_ID="$shmid"
        trace "using /tmp/wait_for_shmid __AFL_SHM_ID=${__AFL_SHM_ID}"
        return 0
      fi
      trace "invalid wait_for_shmid value='${shmid}' attempt=${attempt}"
    else
      trace "/tmp/wait_for_shmid missing attempt=${attempt}"
    fi
    attempt=$((attempt + 1))
    sleep 1
  done

  trace "no valid AFL SHM id available"
  return 1
}

be_runtime_pattern() {
  printf '%s' 'afl-qemu-trace .*starrocks_be|/workspace/binaries/attaching_all_child .*starrocks_be|(^|[[:space:]])(.*/)?starrocks_be([[:space:]]|$)'
}

is_any_be_runtime_alive() {
  pgrep -f "$(be_runtime_pattern)" >/dev/null 2>&1
}

wait_be_runtime_stopped() {
  local max_try="${1:-30}"
  local i=""
  for ((i=1; i<=max_try; ++i)); do
    if ! is_any_be_runtime_alive; then
      return 0
    fi
    if (( i == 1 || i == max_try || i % 5 == 0 )); then
      trace "waiting BE runtime to stop (attempt=${i}/${max_try})"
    fi
    sleep 1
  done
  return 1
}

force_stop_all_be_runtime() {
  local be_pid_file="${STARROCKS_BE_HOME}/bin/be.pid"
  local pid_from_file=""

  if [[ -x "${STARROCKS_BE_HOME}/bin/stop_be.sh" ]]; then
    trace "stop_be.sh attempting graceful stop"
    (
      exec 9>&-
      cd "${STARROCKS_BE_HOME}"
      ./bin/stop_be.sh
    ) >>"${trace_log}" 2>&1 || true
  fi

  if [[ -r "${be_pid_file}" ]]; then
    pid_from_file="$(tr -d '[:space:]' < "${be_pid_file}" || true)"
    if [[ "${pid_from_file}" =~ ^[0-9]+$ ]]; then
      trace "killing BE pid from be.pid=${pid_from_file}"
      kill -9 "${pid_from_file}" 2>/dev/null || true
    fi
    rm -f "${be_pid_file}" || true
  fi

  kill_matching_processes "afl-qemu-trace .*starrocks_be" "afl-qemu-trace"
  kill_matching_processes "/workspace/binaries/attaching_all_child .*starrocks_be" "attaching_all_child"
  kill_matching_processes "${STARROCKS_BE_BIN}" "starrocks_be"
  kill_matching_processes "starrocks_be" "starrocks_be-generic"

  if wait_be_runtime_stopped 25; then
    trace "confirmed BE runtime stopped"
  else
    trace "BE runtime still present after stop attempts"
    pgrep -fa "$(be_runtime_pattern)" >>"${trace_log}" 2>&1 || true
  fi
}

start_be_native_once() {
  trace "starting BE in native prestart mode"
  (
    exec 9>&-
    cd "${STARROCKS_BE_HOME}"
    export LD_LIBRARY_PATH="$PWD/lib:$JAVA_HOME/lib/server:$JAVA_HOME/lib:$PWD/lib/hadoop/native:${LD_LIBRARY_PATH:-}"
    export JEMALLOC_CONF="${JEMALLOC_CONF:-percpu_arena:percpu,oversize_threshold:0,muzzy_decay_ms:5000,dirty_decay_ms:5000,metadata_thp:auto,background_thread:true,prof:true,prof_active:false}"
    setsid ./lib/starrocks_be >>"${trace_log}" 2>&1 &
  )
}

start_be_qemu_once() {
  trace "starting BE in qemu mode __AFL_SHM_ID=${__AFL_SHM_ID}"
  (
    exec 9>&-
    cd "${STARROCKS_BE_HOME}"
    export LD_LIBRARY_PATH="$PWD/lib:$JAVA_HOME/lib/server:$JAVA_HOME/lib:$PWD/lib/hadoop/native:${LD_LIBRARY_PATH:-}"
    export JEMALLOC_CONF="${JEMALLOC_CONF:-percpu_arena:percpu,oversize_threshold:0,muzzy_decay_ms:5000,dirty_decay_ms:5000,metadata_thp:auto,background_thread:true,prof:true,prof_active:false}"
    __AFL_SHM_ID="${__AFL_SHM_ID}" setsid \
      /workspace/binaries/attaching_all_child \
      /workspace/binaries/afl-qemu-trace \
      ./lib/starrocks_be >>"${trace_log}" 2>&1 &
  )
}

resolve_java_home() {
  if [[ -n "${JAVA_HOME:-}" && -d "${JAVA_HOME}" ]]; then
    return 0
  fi
  if command -v java >/dev/null 2>&1; then
    JAVA_HOME="$(dirname "$(dirname "$(readlink -f "$(command -v java)")")")"
    export JAVA_HOME
    return 0
  fi
  return 1
}

detect_tcmalloc_heap_limit_mb() {
  local mem_limit_bytes=""
  local cgfile=""

  for cgfile in \
    /sys/fs/cgroup/memory.max \
    /sys/fs/cgroup/kubepods/memory.max \
    /sys/fs/cgroup/memory/memory.limit_in_bytes; do
    if [[ -r "${cgfile}" ]]; then
      mem_limit_bytes="$(tr -d '[:space:]' < "${cgfile}")"
      if [[ "${mem_limit_bytes}" =~ ^[0-9]+$ ]] && ((mem_limit_bytes > 0)) && ((mem_limit_bytes < 1152921504606846976)); then
        break
      fi
    fi
    mem_limit_bytes=""
  done

  if [[ -z "${mem_limit_bytes}" ]]; then
    mem_limit_bytes="$(awk '/MemTotal:/ {print $2 * 1024}' /proc/meminfo 2>/dev/null || true)"
  fi

  if ! [[ "${mem_limit_bytes}" =~ ^[0-9]+$ ]] || ((mem_limit_bytes <= 0)); then
    printf '%s\n' 4096
    return 0
  fi

  local mem_limit_mb=$((mem_limit_bytes / 1024 / 1024))
  if ((mem_limit_mb < 1024)); then
    mem_limit_mb=1024
  fi
  printf '%s\n' "${mem_limit_mb}"
}

resolve_storage_root_paths() {
  local conf_file="${STARROCKS_BE_HOME}/conf/be.conf"
  local storage_root_path=""
  local raw_path=""
  local entry=""

  if [[ -r "${conf_file}" ]]; then
    storage_root_path="$(
      sed -nE \
        '/^[[:space:]]*#/d; s/^[[:space:]]*storage_root_path[[:space:]]*=[[:space:]]*(.+)[[:space:]]*$/\1/p' \
        "${conf_file}" | tail -n 1
    )"
  fi

  if [[ -z "${storage_root_path}" ]]; then
    printf '%s\n' "${STARROCKS_BE_HOME}/storage"
    return 0
  fi

  IFS=';' read -r -a storage_entries <<< "${storage_root_path}"
  for entry in "${storage_entries[@]}"; do
    raw_path="${entry%%,*}"
    raw_path="${raw_path#"${raw_path%%[![:space:]]*}"}"
    raw_path="${raw_path%"${raw_path##*[![:space:]]}"}"
    [[ -n "${raw_path}" ]] || continue
    eval "raw_path=\"${raw_path}\""
    printf '%s\n' "${raw_path}"
  done
}

prepare_be_runtime_env() {
  export STARROCKS_HOME="${STARROCKS_BE_HOME}"
  export DORIS_HOME="${DORIS_HOME:-${STARROCKS_HOME}}"
  export UDF_RUNTIME_DIR="${UDF_RUNTIME_DIR:-${STARROCKS_HOME}/lib/udf-runtime}"
  export LOG_DIR="${LOG_DIR:-${STARROCKS_HOME}/log}"
  export PID_DIR="${PID_DIR:-${STARROCKS_HOME}/bin}"

  if [[ -z "${TCMALLOC_HEAP_LIMIT_MB:-}" ]]; then
    export TCMALLOC_HEAP_LIMIT_MB="${STARROCKS_TCMALLOC_HEAP_LIMIT_MB:-$(detect_tcmalloc_heap_limit_mb)}"
  fi

  mkdir -p "${UDF_RUNTIME_DIR}" "${LOG_DIR}" "${PID_DIR}"

  local storage_dir=""
  while IFS= read -r storage_dir; do
    [[ -n "${storage_dir}" ]] || continue
    mkdir -p "${storage_dir}"
  done < <(resolve_storage_root_paths)

  trace "prepared BE runtime env TCMALLOC_HEAP_LIMIT_MB=${TCMALLOC_HEAP_LIMIT_MB} UDF_RUNTIME_DIR=${UDF_RUNTIME_DIR} LOG_DIR=${LOG_DIR} PID_DIR=${PID_DIR}"
}

port_is_ready() {
  local port="$1"
  timeout 1 bash -lc "</dev/tcp/127.0.0.1/${port}" >/dev/null 2>&1
}

wait_port_ready() {
  local port="$1"
  local max_try="$2"
  local i

  for ((i=1; i<=max_try; ++i)); do
    if port_is_ready "${port}"; then
      return 0
    fi
    sleep 1
  done
  return 1
}

trim_spaces() {
  local value="$1"
  value="${value#"${value%%[![:space:]]*}"}"
  value="${value%"${value##*[![:space:]]}"}"
  printf '%s\n' "${value}"
}

require_isql() {
  command -v isql >/dev/null 2>&1
}

run_isql_sql() {
  local sql="$1"
  local dsn="${2:-dsnForFuzzer}"
  printf '%s\nquit;\n' "${sql}" | ODBCINI="${ODBCINI}" isql -v "${dsn}" 9>&-
}

list_backends_compact() {
  run_isql_sql "SHOW BACKENDS;" 2>>"${trace_log}" | awk -F'|' '
    function trim(s) {
      gsub(/^[[:space:]]+|[[:space:]]+$/, "", s)
      return s
    }
    $0 ~ /^\|/ {
      backend_id = trim($2)
      ip = trim($3)
      heartbeat_port = trim($4)
      be_port = trim($5)
      http_port = trim($6)
      brpc_port = trim($7)
      last_start = trim($8)
      last_heartbeat = trim($9)
      alive = trim($10)
      if (backend_id ~ /^[0-9]+$/) {
        printf "%s|%s|%s|%s|%s|%s|%s|%s|%s\n", \
          backend_id, ip, heartbeat_port, be_port, http_port, brpc_port, alive, last_start, last_heartbeat
      }
    }
  '
}

trace_backend_snapshot() {
  local prefix="$1"
  local line=""

  while IFS= read -r line; do
    [[ -n "${line}" ]] || continue
    trace "${prefix} ${line}"
  done < <(list_backends_compact || true)
}

drop_stale_backends() {
  local expected_ip="$1"
  local expected_heartbeat_port="$2"
  local line=""
  local backend_id=""
  local ip=""
  local heartbeat_port=""
  local be_port=""
  local http_port=""
  local brpc_port=""
  local alive=""
  local last_start=""
  local last_heartbeat=""

  while IFS='|' read -r backend_id ip heartbeat_port be_port http_port brpc_port alive last_start last_heartbeat; do
    [[ -n "${backend_id}" ]] || continue
    if [[ "${ip}" == "${expected_ip}" && "${heartbeat_port}" == "${expected_heartbeat_port}" ]]; then
      continue
    fi

    trace "dropping stale backend id=${backend_id} ip=${ip} heartbeat_port=${heartbeat_port} alive=${alive}"
    run_isql_sql "ALTER SYSTEM DROP BACKEND \"${ip}:${heartbeat_port}\";" >/dev/null 2>>"${trace_log}" || true
  done < <(list_backends_compact || true)
}

ensure_backend_registered() {
  local expected_ip="$1"
  local expected_heartbeat_port="$2"
  local line=""
  local backend_id=""
  local ip=""
  local heartbeat_port=""
  local be_port=""
  local http_port=""
  local brpc_port=""
  local alive=""
  local last_start=""
  local last_heartbeat=""

  while IFS='|' read -r backend_id ip heartbeat_port be_port http_port brpc_port alive last_start last_heartbeat; do
    [[ -n "${backend_id}" ]] || continue
    if [[ "${ip}" == "${expected_ip}" && "${heartbeat_port}" == "${expected_heartbeat_port}" ]]; then
      trace "backend already registered id=${backend_id} ip=${ip} heartbeat_port=${heartbeat_port} alive=${alive}"
      return 0
    fi
  done < <(list_backends_compact || true)

  trace "registering backend ${expected_ip}:${expected_heartbeat_port}"
  run_isql_sql "ALTER SYSTEM ADD BACKEND \"${expected_ip}:${expected_heartbeat_port}\";" >/dev/null 2>>"${trace_log}"
}

wait_backend_alive() {
  local expected_ip="$1"
  local expected_heartbeat_port="$2"
  local max_try="$3"
  local i=""
  local backend_id=""
  local ip=""
  local heartbeat_port=""
  local be_port=""
  local http_port=""
  local brpc_port=""
  local alive=""
  local last_start=""
  local last_heartbeat=""
  local found="0"

  for ((i=1; i<=max_try; ++i)); do
    found="0"
    while IFS='|' read -r backend_id ip heartbeat_port be_port http_port brpc_port alive last_start last_heartbeat; do
      [[ -n "${backend_id}" ]] || continue
      if [[ "${ip}" != "${expected_ip}" || "${heartbeat_port}" != "${expected_heartbeat_port}" ]]; then
        continue
      fi

      found="1"
      if (( i == 1 || i == max_try || i % 5 == 0 )); then
        trace "backend status id=${backend_id} ip=${ip} heartbeat_port=${heartbeat_port} be_port=${be_port} http_port=${http_port} brpc_port=${brpc_port} alive=${alive} last_start='${last_start}' last_heartbeat='${last_heartbeat}'"
      fi

      if [[ "${alive}" == "true" && "${be_port}" != "-1" && "${http_port}" != "-1" && "${brpc_port}" != "-1" ]]; then
        return 0
      fi
    done < <(list_backends_compact || true)

    if [[ "${found}" == "0" && ( "${i}" == "1" || "${i}" == "${max_try}" || $((i % 5)) == 0 ) ]]; then
      trace "backend ${expected_ip}:${expected_heartbeat_port} not visible yet"
    fi
    sleep 1
  done

  return 1
}

source /workspace/scripts/env.sh
export ODBCINI="${ODBCINI:-/workspace/configs/odbc.ini}"
prestart_mode=0

lock_file="${STARROCKS_RESET_LOCK_FILE:-/tmp/starrocks_reset.lock}"
if [[ -z "${STARROCKS_RESET_LOCK_HELD:-}" ]]; then
  exec 9>"${lock_file}"
  trace "waiting flock fd=9 ${lock_file}"
  flock -x 9
  export STARROCKS_RESET_LOCK_HELD=1
  trace "acquired flock fd=9"
fi

resolve_java_home || {
  trace "JAVA_HOME cannot be resolved"
  exit 1
}

prepare_be_runtime_env

STARROCKS_BE_BIN="${STARROCKS_BE_HOME}/lib/starrocks_be"
[[ -x "${STARROCKS_BE_BIN}" ]] || {
  trace "BE binary missing: ${STARROCKS_BE_BIN}"
  exit 1
}
[[ -x /workspace/binaries/afl-qemu-trace ]] || {
  trace "afl-qemu-trace missing"
  exit 1
}
[[ -x /workspace/binaries/attaching_all_child ]] || {
  trace "attaching_all_child missing"
  exit 1
}
require_isql || {
  trace "isql missing; cannot verify backend registration"
  exit 1
}

if ! resolve_afl_shmid; then
  if [[ "${STARROCKS_ALLOW_NATIVE_PRESTART:-0}" == "1" ]]; then
    prestart_mode=1
    trace "no AFL SHM id available; using native prestart mode"
  else
    trace "refuse native BE launch because AFL SHM id is unavailable"
    exit 1
  fi
fi

force_stop_all_be_runtime

if [[ "${STARROCKS_FORCE_RESTART_FE:-0}" == "1" ]]; then
  if [[ -x "${STARROCKS_FE_HOME}/bin/stop_fe.sh" ]]; then
    trace "force stopping FE"
    (cd "${STARROCKS_FE_HOME}" && JAVA_HOME="${JAVA_HOME}" ./bin/stop_fe.sh) >>"${trace_log}" 2>&1 || true
    sleep 1
  fi
fi

if ! port_is_ready "${STARROCKS_FE_MYSQL_PORT}"; then
  trace "starting FE via official start_fe.sh --daemon"
  (
    exec 9>&-
    cd "${STARROCKS_FE_HOME}"
    # Official common.sh assumes `ulimit -u` prints a number. In this container
    # it prints `unlimited`, which produces a noisy shell warning on every start.
    ulimit -u 65535 >/dev/null 2>&1 || true
    JAVA_HOME="${JAVA_HOME}" ./bin/start_fe.sh --daemon
  ) >>"${trace_log}" 2>&1 || true
fi

if wait_port_ready "${STARROCKS_FE_MYSQL_PORT}" 40; then
  trace "FE mysql port ${STARROCKS_FE_MYSQL_PORT} is ready"
else
  trace "FE mysql port ${STARROCKS_FE_MYSQL_PORT} is not ready"
fi

starrocks_backend_ip="$(hostname -i | awk '{print $1}')"
starrocks_backend_ip="$(trim_spaces "${starrocks_backend_ip}")"
[[ -n "${starrocks_backend_ip}" ]] || {
  trace "failed to resolve StarRocks backend ip"
  exit 1
}
trace "resolved backend ip=${starrocks_backend_ip} heartbeat_port=${STARROCKS_BE_HEARTBEAT_PORT}"
drop_stale_backends "${starrocks_backend_ip}" "${STARROCKS_BE_HEARTBEAT_PORT}"

start_ok=0
for start_attempt in 1 2; do
  if (( prestart_mode )); then
    start_be_native_once
  else
    start_be_qemu_once
  fi

  sleep 2
  if (( prestart_mode )); then
    if pgrep -f "${STARROCKS_BE_BIN}" >/dev/null 2>&1 || pgrep -f '(^|[[:space:]])(.*/)?starrocks_be([[:space:]]|$)' >/dev/null 2>&1; then
      trace "BE native prestart process is alive (attempt=${start_attempt})"
    else
      trace "BE native prestart process is not alive (attempt=${start_attempt})"
    fi
  else
    if pgrep -f "afl-qemu-trace .*starrocks_be" >/dev/null 2>&1; then
      trace "BE qemu wrapper process is alive (attempt=${start_attempt})"
    else
      trace "BE qemu wrapper not alive (attempt=${start_attempt})"
      force_stop_all_be_runtime
      if (( start_attempt < 2 )); then
        trace "retrying BE qemu launch after wrapper missing"
        continue
      fi
      break
    fi
  fi

  if wait_port_ready "${STARROCKS_BE_THRIFT_PORT}" 12; then
    trace "BE thrift port ${STARROCKS_BE_THRIFT_PORT} is ready (attempt=${start_attempt})"
    start_ok=1
    break
  fi

  trace "BE thrift port ${STARROCKS_BE_THRIFT_PORT} is not ready (attempt=${start_attempt})"
  force_stop_all_be_runtime
done

if (( start_ok == 0 )); then
  trace "failed to start BE runtime after retries"
  exit 1
fi

if (( prestart_mode )) && [[ "${STARROCKS_PRESTART_ONLY:-0}" == "1" ]]; then
  trace "prestart-only mode enabled; skip backend register/alive checks"
  exit 0
fi

ensure_backend_registered "${starrocks_backend_ip}" "${STARROCKS_BE_HEARTBEAT_PORT}" || {
  trace "failed to register backend ${starrocks_backend_ip}:${STARROCKS_BE_HEARTBEAT_PORT}"
  trace_backend_snapshot "backend-snapshot"
  exit 1
}

if wait_backend_alive "${starrocks_backend_ip}" "${STARROCKS_BE_HEARTBEAT_PORT}" 40; then
  trace "backend ${starrocks_backend_ip}:${STARROCKS_BE_HEARTBEAT_PORT} is alive"
else
  trace "backend ${starrocks_backend_ip}:${STARROCKS_BE_HEARTBEAT_PORT} did not become alive"
  trace_backend_snapshot "backend-snapshot"
  exit 1
fi

exit 0
