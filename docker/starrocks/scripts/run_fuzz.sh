#!/bin/bash

set -euo pipefail

export GRIFFIN_CONTAINER="${GRIFFIN_CONTAINER:-1}"

source /workspace/scripts/base_env.sh
source /workspace/scripts/env.sh

write_official_squirrel_config_if_needed() {
  [[ -n "${SQLSIM_OFFICIAL_SQUIRREL_DB:-}" ]] || return 0
  [[ -n "${SQLSIM_OFFICIAL_SQUIRREL_MUTATOR_DIR:-}" ]] || {
    echo "SQLSIM_OFFICIAL_SQUIRREL_DB is set but SQLSIM_OFFICIAL_SQUIRREL_MUTATOR_DIR is missing." >&2
    exit 1
  }

  if [[ -n "${SQUIRREL_CONFIG:-}" ]]; then
    echo "Using caller-provided SQUIRREL_CONFIG: $SQUIRREL_CONFIG"
    return 0
  fi

  local data_root="$SQLSIM_OFFICIAL_SQUIRREL_MUTATOR_DIR/squirrel/data/fuzz_root"
  local config_dir="/tmp/dfuzz-griffin-official-squirrel"
  local config_path=""

  mkdir -p "$config_dir"

  case "$SQLSIM_OFFICIAL_SQUIRREL_DB" in
  mysql)
    config_path="$config_dir/config_mysql.yml"
    cat >"$config_path" <<EOF
---
required: ["init_lib", "data_lib", "db", "passwd", "user_name", "host", "sock_path", "db_prefix", "startup_cmd"]
should_exist: ["init_lib", "data_lib"]
init_lib: $data_root/mysql_init_lib
data_lib: $data_root/global_data_lib_mysql
db: mysql
passwd: ''
user_name: root
host: localhost
sock_path: /tmp/mysql.sock
db_prefix: test
startup_cmd: "dummy &"
EOF
    ;;
  postgresql)
    config_path="$config_dir/config_postgresql.yml"
    cat >"$config_path" <<EOF
---
required: ["init_lib", "data_lib", "db", "passwd", "user_name", "host", "db_name", "startup_cmd"]
should_exist: ["init_lib", "data_lib"]
init_lib: $data_root/pqsql_init_lib
data_lib: $data_root/global_data_lib_pqsql
db: postgresql
passwd: ''
user_name: dummy
db_name: postgres
host: localhost
port: 5432
startup_cmd: "dummy &"
EOF
    ;;
  sqlite)
    config_path="$config_dir/config_sqlite.yml"
    cat >"$config_path" <<EOF
---
required: ["init_lib", "pragma"]
should_exist: ["init_lib", "pragma"]
init_lib: $data_root/init_lib
pragma: $data_root/pragma
db: sqlite
EOF
    ;;
  *)
    echo "Unsupported SQLSIM_OFFICIAL_SQUIRREL_DB: $SQLSIM_OFFICIAL_SQUIRREL_DB" >&2
    exit 1
    ;;
  esac

  export SQUIRREL_CONFIG="$config_path"
  echo "Generated official raw Squirrel config: $SQUIRREL_CONFIG"
}

prepend_ld_preload() {
  local lib_path="$1"
  [[ -f "${lib_path}" ]] || return 0
  case " ${LD_PRELOAD:-} " in
    *" ${lib_path} "*) ;;
    *)
      export LD_PRELOAD="${lib_path}${LD_PRELOAD:+ ${LD_PRELOAD}}"
      ;;
  esac
}

# The metadata mutator dlopens libmyodbc8a.so after several other DSOs are
# already loaded. Preloading it here avoids static-TLS allocation failures.
prepend_ld_preload /workspace/libraries/libmyodbc8a.so
export ODBCINI="${ODBCINI:-/workspace/configs/odbc.ini}"

export AFL_DISABLE_TRIM=1
export AFL_CUSTOM_MUTATOR_ONLY=1
export SQLSIM_DSN_NAME=dsnForMutator
export AFL_CRASH_EXITCODE=88
export AFL_FAST_CAL=1
export AFL_MAP_SIZE=${AFL_MAP_SIZE:-8388608}
export AFL_NO_AFFINITY=1
export AFL_SKIP_CPUFREQ=1
export AFL_I_DONT_CARE_ABOUT_MISSING_CRASHES=1

if [[ -z "${NO_AFL_SHUFFLE_QUEUE:-}" ]]; then
  export AFL_SHUFFLE_QUEUE=1
fi

if [[ -n "${SQLSIM_RUN_FUZZ_CWD:-}" ]]; then
  cd "${SQLSIM_RUN_FUZZ_CWD}"
fi

write_official_squirrel_config_if_needed

if [[ "${STARROCKS_RUN_FUZZ_PRESTART_RESET:-1}" == "1" ]]; then
  timeout "${STARROCKS_PRESTART_RESET_TIMEOUT_SEC:-90}" \
    env STARROCKS_ALLOW_NATIVE_PRESTART=1 \
        STARROCKS_PRESTART_ONLY=1 \
        bash -lc '/workspace/scripts/reset_lv1_qemu_mode.sh > /dev/null 2> /dev/null'
fi

run_afl_fuzz_once() {
  "$GRIFFIN_AFLPP_PATH/afl-fuzz" \
    -i "$GRIFFIN_INPUT_PATH" \
    -o "$GRIFFIN_OUTPUT_PATH" \
    -t 100000 \
    $SQLSIM_AFL_MASTER_SLAVE_SETTING \
    -- /workspace/bld_griffin/autodriver_odbc_v5_aflpp "$SQLSIM_FUZZ_DSN_TARGET"
}

read_wait_for_shmid_file() {
  local shmid=""
  [[ -r /tmp/wait_for_shmid ]] || return 1
  shmid="$(tr -d '[:space:]' < /tmp/wait_for_shmid)"
  [[ "${shmid}" =~ ^[0-9]+$ ]] || return 1
  printf '%s\n' "${shmid}"
}

read_running_be_qemu_shmid() {
  local qemu_pid=""
  qemu_pid="$(pgrep -f 'afl-qemu-trace .*starrocks_be' | head -n 1 || true)"
  [[ -n "${qemu_pid}" && -r "/proc/${qemu_pid}/environ" ]] || return 1

  tr '\0' '\n' < "/proc/${qemu_pid}/environ" | sed -n 's/^__AFL_SHM_ID=//p' | head -n 1
}

monitor_and_rebind_be_after_bootstrap() {
  local afl_pid="$1"
  local deadline=$((SECONDS + ${STARROCKS_QEMU_REBIND_TIMEOUT_SEC:-120}))
  local wait_for_shmid=""
  local be_qemu_shmid=""

  while kill -0 "${afl_pid}" 2>/dev/null; do
    if (( SECONDS >= deadline )); then
      return 0
    fi

    wait_for_shmid="$(read_wait_for_shmid_file || true)"
    be_qemu_shmid="$(read_running_be_qemu_shmid || true)"

    if [[ "${wait_for_shmid}" =~ ^[0-9]+$ ]] &&
       [[ ! "${be_qemu_shmid}" =~ ^[0-9]+$ || "${wait_for_shmid}" != "${be_qemu_shmid}" ]]; then
      if [[ "${be_qemu_shmid}" =~ ^[0-9]+$ ]]; then
        printf '[starrocks-run_fuzz] rebinding BE qemu shm from %s to %s via reset_lv1_qemu_mode.sh\n' \
          "${be_qemu_shmid}" "${wait_for_shmid}" >&2
      else
        printf '[starrocks-run_fuzz] rebinding BE from native prestart to qemu shm %s via reset_lv1_qemu_mode.sh\n' \
          "${wait_for_shmid}" >&2
      fi
      timeout "${STARROCKS_QEMU_REBIND_RESET_TIMEOUT_SEC:-60}" \
        bash -lc '/workspace/scripts/reset_lv1_qemu_mode.sh > /dev/null 2> /dev/null' || true
      return 0
    fi

    sleep 1
  done
}

retry_attempt=0
retry_limit="${STARROCKS_AFL_START_RETRY_ATTEMPTS:-2}"
retry_delay_sec="${STARROCKS_AFL_START_RETRY_DELAY_SEC:-3}"

while true; do
  retry_attempt=$((retry_attempt + 1))
  rm -f /tmp/wait_for_shmid
  run_afl_fuzz_once &
  afl_pid=$!
  monitor_and_rebind_be_after_bootstrap "${afl_pid}" &
  rebind_pid=$!

  if wait "${afl_pid}"; then
    rc=0
  else
    rc=$?
  fi

  wait "${rebind_pid}" || true
  if (( rc == 0 )); then
    exit 0
  fi

  if (( retry_attempt >= retry_limit )); then
    exit "${rc}"
  fi

  if [[ -f "${GRIFFIN_OUTPUT_PATH}/default/fuzzer_stats" ]]; then
    exit "${rc}"
  fi

  printf '[starrocks-run_fuzz] afl-fuzz exited rc=%s during bootstrap, retrying attempt=%s/%s after %ss\n' \
    "${rc}" "$((retry_attempt + 1))" "${retry_limit}" "${retry_delay_sec}" >&2
  rm -rf "${GRIFFIN_OUTPUT_PATH}/default"
  sleep "${retry_delay_sec}"
done
