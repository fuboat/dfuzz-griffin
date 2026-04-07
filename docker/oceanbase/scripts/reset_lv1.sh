#!/bin/bash

set -euo pipefail

reset_lock_file="${OBSERVER_RESET_LOCK_FILE:-/tmp/ob_reset_lv1.lock}"
reset_lock_timeout_sec="${OBSERVER_RESET_LOCK_TIMEOUT_SEC:-0}"

has_live_observer() {
  local pid state
  while read -r pid; do
    [[ -n "$pid" ]] || continue
    state="$(awk '/^State:/{print $2}' "/proc/$pid/status" 2>/dev/null || true)"
    if [[ "$state" != "Z" ]]; then
      return 0
    fi
  done < <(pgrep -x observer || true)
  return 1
}

observer_wrapper_pattern() {
  local wrapper_bin="${OBSERVER_ATTACHING_ALL_CHILD_BIN:-${OBSERVER_WRAPPER_BIN:-/workspace/binaries/attaching_all_child}}"
  printf '%s' "${wrapper_bin} .*/observer"
}

# Serialize reset executions to avoid concurrent store delete/restore races.
exec 9>"$reset_lock_file"
trap 'exec 9>&-' EXIT
if [[ "$reset_lock_timeout_sec" == "0" ]]; then
  flock -x 9
else
  if ! flock -x -w "$reset_lock_timeout_sec" 9; then
    echo "failed to acquire reset lock: $reset_lock_file"
    exit 1
  fi
fi

wait_for_dsn() {
  local dsn="${1:-dsnForFuzzer}"
  local tries="${2:-120}"
  local i
  for ((i=1; i<=tries; ++i)); do
    if [[ -x "$obclient_bin" ]]; then
      if obclient_exec "select 1;" > /dev/null 2>&1; then
        obclient_exec "create database if not exists mysql; create database if not exists test;" \
          > /dev/null 2>&1 || true
        if isql "$dsn" < /dev/null > /dev/null 2> /dev/null; then
          return 0
        fi
      fi
      obclient_exec "alter system bootstrap ZONE 'zone1' SERVER '127.0.0.1:2882';" \
        > /dev/null 2>&1 || true
    fi
    if isql "$dsn" < /dev/null > /dev/null 2> /dev/null; then
      return 0
    fi
    if ! has_live_observer; then
      return 1
    fi
    sleep 1
  done
  return 1
}

obclient_exec() {
  local sql="$1"
  local timeout_sec="${OBCLIENT_TIMEOUT_SEC:-8}"
  timeout "${timeout_sec}s" \
    "$obclient_bin" -h127.0.0.1 -P2881 -uroot -e "$sql"
}

ensure_baseline_databases() {
  local tries="${1:-120}"
  local i

  [[ -x "$obclient_bin" ]] || return 1

  for ((i=1; i<=tries; ++i)); do
    obclient_exec "create database if not exists mysql; create database if not exists test;" \
      > /dev/null 2>&1 || true
    if timeout 8s "$obclient_bin" -h127.0.0.1 -P2881 -uroot mysql -e "select 1;" \
      > /dev/null 2>&1 &&
      timeout 8s "$obclient_bin" -h127.0.0.1 -P2881 -uroot test -e "select 1;" \
      > /dev/null 2>&1 &&
      isql dsnForFuzzerSelectOnly < /dev/null > /dev/null 2> /dev/null; then
      return 0
    fi
    if ! has_live_observer; then
      return 1
    fi
    sleep 1
  done

  return 1
}

is_valid_shmid() {
  local sid="$1"
  [[ "$sid" =~ ^[0-9]+$ ]] || return 1
  ipcs -m | awk 'NR > 3 {print $2}' | grep -qx "$sid"
}

get_shmid_size_bytes() {
  local sid="$1"
  ipcs -m | awk -v target="$sid" 'NR > 3 && $2 == target {print $5; exit}'
}

shmid_meets_min_size() {
  local sid="$1"
  local min_size="${2:-0}"
  local sid_size

  sid_size="$(get_shmid_size_bytes "$sid")"
  [[ "$sid_size" =~ ^[0-9]+$ ]] || return 1
  (( sid_size >= min_size ))
}

resolve_afl_shm_id_from_process_tree() {
  local min_size="${1:-0}"
  local current_pid="$$"
  local level=0
  local max_levels=12
  local parent_pid sid sid_size

  while (( level < max_levels )); do
    parent_pid="$(awk '/^PPid:/{print $2}' "/proc/$current_pid/status" 2>/dev/null || true)"
    [[ "$parent_pid" =~ ^[0-9]+$ ]] || break
    (( parent_pid > 1 )) || break

    while read -r sid; do
      [[ -n "$sid" ]] || continue
      is_valid_shmid "$sid" || continue

      sid_size="$(get_shmid_size_bytes "$sid")"
      [[ "$sid_size" =~ ^[0-9]+$ ]] || continue
      if (( sid_size >= min_size )); then
        echo "$sid"
        return 0
      fi
    done < <(awk '/\/SYSV/ {print $5}' "/proc/$parent_pid/maps" 2>/dev/null | sort -u)

    current_pid="$parent_pid"
    ((level += 1))
  done

  return 1
}

resolve_afl_shm_id() {
  local min_size="${1:-0}"
  local main_shmid_path="${OBSERVER_AFL_MAIN_SHMID_PATH:-${SQLSIM_AFL_MAIN_SHMID_PATH:-${SQLSIM_WAIT_FOR_SHMID_OUTPUT_PATH:-/tmp/oceanbase_afl_main_shmid}}}"
  local candidate=""
  local sid_size=""

  if [[ -n "${__AFL_SHM_ID:-}" ]] && is_valid_shmid "${__AFL_SHM_ID}"; then
    if shmid_meets_min_size "${__AFL_SHM_ID}" "$min_size"; then
      echo "${__AFL_SHM_ID}"
      return 0
    fi
    sid_size="$(get_shmid_size_bytes "${__AFL_SHM_ID}")"
    echo "reset_lv1: ignore __AFL_SHM_ID=${__AFL_SHM_ID}, shm_size=${sid_size:-unknown} < required=${min_size}" >&2
  fi

  if [[ -r "$main_shmid_path" ]]; then
    candidate="$(tr -d '[:space:]' < "$main_shmid_path")"
    if is_valid_shmid "$candidate"; then
      if shmid_meets_min_size "$candidate" "$min_size"; then
        echo "$candidate"
        return 0
      fi
      sid_size="$(get_shmid_size_bytes "$candidate")"
      echo "reset_lv1: ignore shm from ${main_shmid_path}: id=${candidate} size=${sid_size:-unknown} < required=${min_size}" >&2
    fi
  fi

  if resolve_afl_shm_id_from_process_tree "$min_size"; then
    return 0
  fi

  return 1
}

recycle_store_dir() {
  local target="$1"
  local recycled
  if [[ ! -e "$target" ]]; then
    return 0
  fi

  recycled="${target}.old.$(date +%s).$$"
  if ! mv "$target" "$recycled"; then
    return 1
  fi

  # Delete old content asynchronously to keep reset latency stable.
  rm -rf "$recycled" 9>&- > /dev/null 2>&1 &
  return 0
}

wait_old_observer_exit() {
  local max_tries="${OBSERVER_KILL_RETRY_MAX:-120}"
  local sleep_sec="${OBSERVER_KILL_RETRY_SLEEP_SEC:-0.2}"
  local try pid state has_any has_live

  for ((try=1; try<=max_tries; ++try)); do
    has_any=0
    has_live=0

    while read -r pid; do
      [[ -n "$pid" ]] || continue
      has_any=1
      state="$(awk '/^State:/{print $2}' "/proc/$pid/status" 2>/dev/null || true)"
      if [[ "$state" != "Z" ]]; then
        has_live=1
      fi
      kill -9 "$pid" > /dev/null 2>&1 || true
    done < <(pgrep -x observer || true)

    while read -r pid; do
      [[ -n "$pid" ]] || continue
      has_any=1
      state="$(awk '/^State:/{print $2}' "/proc/$pid/status" 2>/dev/null || true)"
      if [[ "$state" != "Z" ]]; then
        has_live=1
      fi
      kill -9 "$pid" > /dev/null 2>&1 || true
    done < <(pgrep -f "$(observer_wrapper_pattern)" || true)

    if [[ "$has_any" -eq 0 || "$has_live" -eq 0 ]]; then
      return 0
    fi

    echo "waiting old observer instance to be killed..."
    sleep "$sleep_sec"
  done

  echo "observer kill timeout, continuing with startup."
  return 0
}

observer_bin="${OBSERVER_BIN:-/lab/oceanbase/build_afl/src/observer/observer}"
observer_wrapper_bin="${OBSERVER_ATTACHING_ALL_CHILD_BIN:-${OBSERVER_WRAPPER_BIN:-/workspace/binaries/attaching_all_child}}"
obclient_bin="${OBCLIENT_BIN:-/lab/oceanbase/deps/3rd/u01/obclient/bin/obclient}"
obclient_lib_dir="${OBCLIENT_LIB_DIR:-/lab/oceanbase/deps/3rd/u01/obclient/lib}"
store_dir="${OBSERVER_STORE_DIR:-/tmp/ob_fuzz_store}"
store_backup_dir="${OBSERVER_STORE_BACKUP_DIR:-/tmp/ob_fuzz_store_backup}"
observer_log="${OBSERVER_STDOUT_LOG:-/tmp/observer_reset_lv1.log}"
observer_opts="${OBSERVER_OPTS:-__min_full_resource_pool_memory=1073741824,datafile_size=2G,datafile_next=2G,datafile_maxsize=8G,log_disk_size=2G,memory_limit=4G,system_memory=1G,cpu_count=8,cache_wash_threshold=512M,workers_per_cpu_quota=10,schema_history_expire_time=1d,net_thread_count=4,syslog_io_bandwidth_limit=1G}"
observer_afl_map_size="${OBSERVER_AFL_MAP_SIZE:-5050296}"
observer_reset_require_valid_afl_shm="${OBSERVER_RESET_REQUIRE_VALID_AFL_SHM:-0}"
observer_shm_id=""

# Original container mode: keep legacy chroot startup behavior when AFL lab binary is absent.
if [[ ! -x "$observer_bin" ]] && [[ -x /root/oceanbase_plat/root/ob/bin/observer ]]; then
  chroot /root/oceanbase_plat/ bash -c "
  cd /root/ob/
  export LD_LIBRARY_PATH=/root/ob/lib:
  /root/ob/bin/observer -r 127.0.0.1:2882:2881 -p 2881 -P 2882 -z zone1 -n obcluster -c 1 -d /root/ob/store -i lo -l INFO
  "
  if ! wait_for_dsn dsnForFuzzer 120; then
    echo "server start failed."
    exit 1
  fi
  exit 0
fi

# Lab mode: run AFL-built observer directly and bootstrap once when needed.
if [[ ! -x "$observer_bin" ]]; then
  echo "observer binary not found: $observer_bin"
  exit 1
fi

if [[ ! -x "$observer_wrapper_bin" ]]; then
  echo "observer wrapper binary not found: $observer_wrapper_bin"
  exit 1
fi

if [[ -x "$obclient_bin" ]]; then
  export LD_LIBRARY_PATH="$obclient_lib_dir:${LD_LIBRARY_PATH:-}"
fi

if observer_shm_id="$(resolve_afl_shm_id "$observer_afl_map_size")"; then
  echo "reset_lv1: using __AFL_SHM_ID=$observer_shm_id"
else
  echo "reset_lv1: no valid AFL main shm id found, observer will start without shared bitmap"
  if [[ "$observer_reset_require_valid_afl_shm" == "1" ]]; then
    exit 1
  fi
  observer_shm_id=""
fi

wait_old_observer_exit

if [[ -d "$store_backup_dir" ]]; then
  if ! recycle_store_dir "$store_dir"; then
    rm -rf "$store_dir"
  fi
  cp -a "$store_backup_dir" "$store_dir"
else
  if ! recycle_store_dir "$store_dir"; then
    rm -rf "$store_dir"
  fi
  mkdir -p "$store_dir"/{clog,slog,sstable,etc2,tenant}
fi

if [[ -n "$observer_shm_id" ]]; then
  __AFL_SHM_ID="$observer_shm_id" AFL_MAP_SIZE="$observer_afl_map_size" \
    setsid "$observer_wrapper_bin" "$observer_bin" \
      -N \
      -r 127.0.0.1:2882:2881 \
      -p 2881 -P 2882 -z zone1 -n obcluster -c 1 \
      -d "$store_dir" -i lo -l INFO \
      -o "$observer_opts" \
      9>&- > "$observer_log" 2>&1 &
else
  AFL_MAP_SIZE="$observer_afl_map_size" \
    setsid "$observer_wrapper_bin" "$observer_bin" \
      -N \
      -r 127.0.0.1:2882:2881 \
      -p 2881 -P 2882 -z zone1 -n obcluster -c 1 \
      -d "$store_dir" -i lo -l INFO \
      -o "$observer_opts" \
      9>&- > "$observer_log" 2>&1 &
fi

if [[ ! -d "$store_backup_dir" ]]; then
  if [[ ! -x "$obclient_bin" ]]; then
    echo "obclient not found: $obclient_bin"
    exit 1
  fi
  for _ in $(seq 1 120); do
    if obclient_exec "select 1;" > /dev/null 2>&1; then
      break
    fi
    if ! has_live_observer; then
      echo "observer exited before bootstrap."
      exit 1
    fi
    sleep 1
  done
  obclient_exec "alter system bootstrap ZONE 'zone1' SERVER '127.0.0.1:2882';" > /dev/null 2>&1 || true
  if ! ensure_baseline_databases 120; then
    echo "baseline databases were not ready after bootstrap."
    exit 1
  fi
  cp -a "$store_dir" "$store_backup_dir"
fi

if ! wait_for_dsn dsnForFuzzerSelectOnly 180; then
  echo "server start failed."
  exit 1
fi

# Keep MySQL-baseline-compatible DSNs stable across recycled stores.
if [[ -x "$obclient_bin" ]]; then
  obclient_exec "create database if not exists mysql; create database if not exists test;" \
    > /dev/null 2>&1 || true
fi
