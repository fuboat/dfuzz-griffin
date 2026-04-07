#!/bin/bash

set -euo pipefail

export GRIFFIN_CONTAINER="${GRIFFIN_CONTAINER:-1}"
source /workspace/scripts/base_env.sh
source /workspace/scripts/env.sh

rebind_observer_to_afl_shm_async() {
  local output_path="${SQLSIM_AFL_MAIN_SHMID_PATH:-${SQLSIM_WAIT_FOR_SHMID_OUTPUT_PATH:-/tmp/oceanbase_afl_main_shmid}}"
  local ack_path="${SQLSIM_WAIT_FOR_SHMID_ACK_PATH:-/tmp/oceanbase_wait_for_shmid.ready}"
  local timeout_ms="${OBSERVER_REBIND_WAIT_TIMEOUT_MS:-0}"
  local reset_retries="${OBSERVER_REBIND_RESET_RETRIES:-6}"
  local reset_retry_sleep_sec="${OBSERVER_REBIND_RESET_RETRY_SLEEP_SEC:-0.5}"
  local required_shm_size="${OBSERVER_AFL_MAP_SIZE:-5050296}"
  local rebind_log_path="${OBSERVER_REBIND_LOG_PATH:-/tmp/oceanbase_rebind.log}"
  local shmid=""
  local shmid_size=""
  local i
  local attempt

  is_valid_shmid() {
    local sid="$1"
    [[ "$sid" =~ ^[0-9]+$ ]] || return 1
    ipcs -m | awk 'NR > 3 {print $2}' | grep -qx "$sid"
  }

  get_shmid_size_bytes() {
    local sid="$1"
    ipcs -m | awk -v target="$sid" 'NR > 3 && $2 == target {print $5; exit}'
  }

  resolve_main_shmid_from_process_tree() {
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

  rm -f "$output_path" "$ack_path"

  (
    printf '[%s] rebind wait start: output=%s ack=%s timeout_ms=%s retries=%s\n' \
      "$(date '+%F %T')" "$output_path" "$ack_path" "$timeout_ms" "$reset_retries" \
      >> "$rebind_log_path"

    for ((i = 0; ; ++i)); do
      shmid=""
      if [[ -s "$output_path" ]]; then
        shmid="$(tr -d '[:space:]' < "$output_path")"
      fi
      if [[ "$shmid" =~ ^[0-9]+$ ]]; then
        if ! is_valid_shmid "$shmid"; then
          shmid=""
        else
          shmid_size="$(get_shmid_size_bytes "$shmid")"
          if [[ ! "$shmid_size" =~ ^[0-9]+$ ]] || (( shmid_size < required_shm_size )); then
            shmid=""
          fi
        fi
      fi
      if [[ ! "$shmid" =~ ^[0-9]+$ ]]; then
        shmid="$(resolve_main_shmid_from_process_tree "$required_shm_size" || true)"
      fi

      if [[ "$shmid" =~ ^[0-9]+$ ]]; then
        printf '%s' "$shmid" > "$output_path" 2>/dev/null || true
        for ((attempt = 1; attempt <= reset_retries; ++attempt)); do
          printf '[%s] rebind try=%s shmid=%s\n' \
            "$(date '+%F %T')" "$attempt" "$shmid" \
            >> "$rebind_log_path"
          if OBSERVER_RESET_REQUIRE_VALID_AFL_SHM=1 \
            OBSERVER_AFL_MAIN_SHMID_PATH="$output_path" __AFL_SHM_ID="$shmid" \
            bash /workspace/scripts/reset_lv1.sh >> "$rebind_log_path" 2>&1; then
            printf '[%s] rebind success: shmid=%s\n' \
              "$(date '+%F %T')" "$shmid" \
              >> "$rebind_log_path"
            printf 'ready\n' > "$ack_path"
            exit 0
          fi
          sleep "$reset_retry_sleep_sec"
        done
        printf '[%s] rebind failed after retries: shmid=%s\n' \
          "$(date '+%F %T')" "$shmid" \
          >> "$rebind_log_path"
        printf 'failed\n' > "$ack_path"
        exit 1
      fi
      if [[ "$timeout_ms" =~ ^[0-9]+$ ]] && (( timeout_ms > 0 )) && (( i * 100 >= timeout_ms )); then
        printf '[%s] rebind timeout waiting shmid output\n' "$(date '+%F %T')" \
          >> "$rebind_log_path"
        printf 'failed\n' > "$ack_path"
        exit 1
      fi
      sleep 0.1
    done
  ) &
}

# In the OceanBase container, loading libmyodbc8a.so after sqlsim-linked
# mutators can fail with static TLS allocation errors that unixODBC reports
# as "Can't open lib ... : file not found". Preloading the ODBC driver keeps
# the load order stable.
odbc_driver_preload="${SQLSIM_ODBC_DRIVER_PRELOAD_PATH:-/workspace/libraries/libmyodbc8a.so}"
if [[ -f "$odbc_driver_preload" ]]; then
  case ":${LD_PRELOAD:-}:" in
    *":$odbc_driver_preload:"*) ;;
    *) export LD_PRELOAD="$odbc_driver_preload${LD_PRELOAD:+:$LD_PRELOAD}" ;;
  esac
fi

# Keep Griffin startup ordering deterministic by default: do not run reset
# before afl-fuzz allocates and exports target shm metadata.
# Set OB_RUN_FUZZ_PRESTART_RESET=1 only for local diagnostics.
if [[ -x /workspace/scripts/reset_lv1.sh ]]; then
  if [[ "${OB_RUN_FUZZ_PRESTART_RESET:-0}" == "1" ]]; then
    bash /workspace/scripts/reset_lv1.sh
  fi
  rebind_observer_to_afl_shm_async
fi

exec bash /repo/docker/common/scripts/run_fuzz.sh "$@"
