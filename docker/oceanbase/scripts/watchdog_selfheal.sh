#!/bin/bash

set -uo pipefail

interval_sec="${OB_WATCHDOG_INTERVAL_SEC:-20}"
stats_path="${OB_WATCHDOG_STATS_PATH:-/workspace/fuzzing/fuzz_out_dir/default/fuzzer_stats}"
log_path="${OB_WATCHDOG_LOG_PATH:-/tmp/ob_watchdog.log}"
lock_path="${OB_WATCHDOG_LOCK_PATH:-/tmp/ob_watchdog_heal.lock}"
startup_grace_sec="${OB_WATCHDOG_STARTUP_GRACE_SEC:-180}"
failure_streak_required="${OB_WATCHDOG_FAILURE_STREAK_REQUIRED:-3}"

extract_stat() {
  local key="$1"
  local val
  val="$(awk -F: -v k="$key" '
    {
      key_name = $1
      gsub(/[[:space:]]/, "", key_name)
      if (key_name == k) {
        stat_val = $2
        gsub(/[[:space:]]/, "", stat_val)
        print stat_val
      }
    }
  ' "$stats_path" | tail -n 1)"
  echo "${val:-}"
}

heal_once() {
  local ts="$1"
  {
    flock -n 9 || return 0

    echo "[$ts] heal begin"
    echo "[$ts] cmd: tmux kill-server || true"
    tmux kill-server || true

    echo "[$ts] cmd: pkill -9 afl-fuzz || true"
    pkill -9 afl-fuzz || true
    echo "[$ts] cmd: pkill -9 autodriver_odbc_v5_aflpp || true"
    pkill -9 autodriver_odbc_v5_aflpp || true
    echo "[$ts] cmd: pkill -9 -f /workspace/scripts/run_fuzz.sh || true"
    pkill -9 -f /workspace/scripts/run_fuzz.sh || true
    echo "[$ts] cmd: pkill -9 -f /workspace/scripts/reset_lv1.sh || true"
    pkill -9 -f /workspace/scripts/reset_lv1.sh || true

    echo "[$ts] cmd: rm -rf /workspace/fuzzing/fuzz_out_dir/default*"
    rm -rf /workspace/fuzzing/fuzz_out_dir/default /workspace/fuzzing/fuzz_out_dir/default.* /workspace/fuzzing/fuzz_out_dir/default_*

    export GRIFFIN_CONTAINER=1
    echo "[$ts] cmd: /workspace/scripts/reset_lv1.sh"
    /workspace/scripts/reset_lv1.sh
    local rc_reset=$?
    echo "[$ts] cmd: /workspace/scripts/start_all.sh"
    /workspace/scripts/start_all.sh
    local rc_start=$?
    echo "[$ts] heal command rc: reset_lv1=${rc_reset} start_all=${rc_start}"

    sleep 20
    if [[ -f "$stats_path" ]]; then
      local post_last post_exec post_edges
      post_last="$(extract_stat last_update)"
      post_exec="$(extract_stat execs_done)"
      post_edges="$(extract_stat edges_found)"
      echo "[$ts] heal done stats: last_update=${post_last:-NA} execs_done=${post_exec:-NA} edges_found=${post_edges:-NA}"
    else
      echo "[$ts] heal done stats: missing fuzzer_stats"
    fi
  } 9>"$lock_path" >>"$log_path" 2>&1

  return 0
}

mkdir -p "$(dirname "$log_path")"
touch "$log_path"
echo "[$(date '+%F %T')] watchdog start interval=${interval_sec}s stats=${stats_path}" >>"$log_path"

watchdog_start_ts="$(date +%s)"
failure_streak=0

while true; do
  ts="$(date '+%F %T')"
  now_ts="$(date +%s)"
  reason=""
  edges=""
  last_update=""
  execs_done=""
  in_grace=0

  if (( now_ts - watchdog_start_ts < startup_grace_sec )); then
    in_grace=1
  fi

  if [[ ! -f "$stats_path" ]]; then
    reason="missing_fuzzer_stats"
  else
    edges="$(extract_stat edges_found)"
    last_update="$(extract_stat last_update)"
    execs_done="$(extract_stat execs_done)"

    if [[ -z "$edges" || ! "$edges" =~ ^[0-9]+$ || "$edges" -le 0 ]]; then
      reason="edges_found_non_positive"
    fi
  fi

  if [[ -n "$reason" ]]; then
    if (( in_grace == 1 )); then
      failure_streak=0
      echo "[$ts] unhealthy_but_in_grace reason=${reason} last_update=${last_update:-NA} execs_done=${execs_done:-NA} edges_found=${edges:-NA}" >>"$log_path"
    else
      failure_streak=$((failure_streak + 1))
      if (( failure_streak < failure_streak_required )); then
        echo "[$ts] unhealthy_pending reason=${reason} streak=${failure_streak}/${failure_streak_required} last_update=${last_update:-NA} execs_done=${execs_done:-NA} edges_found=${edges:-NA}" >>"$log_path"
      else
        echo "[$ts] unhealthy reason=${reason} streak=${failure_streak}/${failure_streak_required} last_update=${last_update:-NA} execs_done=${execs_done:-NA} edges_found=${edges:-NA}" >>"$log_path"
        heal_once "$ts"
        failure_streak=0
      fi
    fi
  elif [[ "${OB_WATCHDOG_VERBOSE_HEALTH:-0}" == "1" ]]; then
    failure_streak=0
    echo "[$ts] healthy last_update=${last_update} execs_done=${execs_done} edges_found=${edges}" >>"$log_path"
  else
    failure_streak=0
  fi

  sleep "$interval_sec"
done
