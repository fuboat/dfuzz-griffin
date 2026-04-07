#!/usr/bin/env bash

set -euo pipefail

# Periodic watcher for the standard StarRocks Griffin path.
# By default it reruns run_standard_qemu_fuzz_smoke.sh and stores a compact
# machine-readable summary for each iteration.

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SMOKE_SCRIPT="${SMOKE_SCRIPT:-${SCRIPT_DIR}/run_standard_qemu_fuzz_smoke.sh}"
INTERVAL_SECONDS="${INTERVAL_SECONDS:-600}"
MAX_ITERATIONS="${MAX_ITERATIONS:-0}"
LOG_DIR="${LOG_DIR:-/tmp/starrocks_watch}"
WATCH_LOG="${WATCH_LOG:-${LOG_DIR}/watch.log}"
LATEST_SUMMARY="${LATEST_SUMMARY:-${LOG_DIR}/latest_summary.log}"
LOCK_FILE="${LOCK_FILE:-${LOG_DIR}/watch.lock}"

mkdir -p "${LOG_DIR}"
touch "${WATCH_LOG}" "${LATEST_SUMMARY}"

exec 9>"${LOCK_FILE}"
if ! flock -n 9; then
  echo "watcher already running (lock: ${LOCK_FILE})" | tee -a "${WATCH_LOG}"
  exit 1
fi

log() {
  printf '%s [starrocks-watch] %s\n' "$(date -u '+%Y-%m-%d %H:%M:%S')" "$*" | tee -a "${WATCH_LOG}"
}

write_summary() {
  local state="$1"
  local timestamp="$2"
  local iteration="$3"
  local rc="${4:-}"
  local run_time="${5:-}"
  local execs_done="${6:-}"
  local edges_found="${7:-}"
  local growth_pane_execs_delta="${8:-}"
  local followup_pane_total_execs="${9:-}"
  local sql_probe="${10:-}"
  local target_mode="${11:-}"
  local run_log="${12:-}"

  {
    echo "timestamp=${timestamp}"
    echo "iteration=${iteration}"
    echo "state=${state}"
    echo "rc=${rc}"
    echo "run_time_sec=${run_time}"
    echo "execs_done=${execs_done}"
    echo "edges_found=${edges_found}"
    echo "growth_pane_execs_delta=${growth_pane_execs_delta}"
    echo "followup_pane_total_execs=${followup_pane_total_execs}"
    echo "sql_probe=${sql_probe}"
    echo "target_mode=${target_mode}"
    echo "run_log=${run_log}"
  } >"${LATEST_SUMMARY}"
}

extract_metric() {
  local key="$1"
  local file="$2"
  grep -E "^${key}[[:space:]]*:" "${file}" | tail -n 1 | awk -F: '{gsub(/^[[:space:]]+|[[:space:]]+$/, "", $2); print $2}'
}

iter=0
trap 'rc=$?; log "watcher exiting rc=${rc}"' EXIT
log "watcher started; interval=${INTERVAL_SECONDS}s max_iterations=${MAX_ITERATIONS} smoke_script=${SMOKE_SCRIPT}"

while true; do
  iter=$((iter + 1))
  start_epoch="$(date +%s)"
  ts="$(date -u '+%Y%m%dT%H%M%SZ')"
  run_log="${LOG_DIR}/run_${ts}.log"

  log "iteration=${iter} begin run_log=${run_log}"
  write_summary "running" "${ts}" "${iter}" "" "" "" "" "" "" "" "" "${run_log}"
  if bash "${SMOKE_SCRIPT}" >"${run_log}" 2>&1; then
    rc=0
  else
    rc=$?
  fi

  execs_done="$(extract_metric 'execs_done' "${run_log}" || true)"
  edges_found="$(extract_metric 'edges_found' "${run_log}" || true)"
  target_mode="$(extract_metric 'target_mode' "${run_log}" || true)"
  growth_pane_execs_delta="$(extract_metric 'growth_pane_execs_delta' "${run_log}" || true)"
  followup_pane_total_execs="$(extract_metric 'followup_pane_total_execs' "${run_log}" || true)"
  sql_probe="$(extract_metric 'sql_probe' "${run_log}" || true)"
  run_time="$(( $(date +%s) - start_epoch ))"

  write_summary "completed" "${ts}" "${iter}" "${rc}" "${run_time}" \
    "${execs_done:-}" "${edges_found:-}" "${growth_pane_execs_delta:-}" \
    "${followup_pane_total_execs:-}" "${sql_probe:-}" "${target_mode:-}" "${run_log}"

  log "iteration=${iter} done rc=${rc} run_time_sec=${run_time} execs_done=${execs_done:-NA} edges_found=${edges_found:-NA} pane_delta=${growth_pane_execs_delta:-NA} pane_total=${followup_pane_total_execs:-NA} sql_probe=${sql_probe:-NA} target_mode=${target_mode:-NA}"

  if (( MAX_ITERATIONS > 0 && iter >= MAX_ITERATIONS )); then
    log "reached max_iterations=${MAX_ITERATIONS}, stopping watcher"
    break
  fi

  # Avoid leaking lock fd into orphaned sleep processes.
  sleep "${INTERVAL_SECONDS}" 9>&-
done
