#!/usr/bin/env bash

set -euo pipefail

# Standard-path verification wrapper.
# This script is the preferred one-shot check for the validated Griffin flow:
# host -> final griffin_starrocks image -> /workspace/scripts/start_all.sh ->
# FE normal start + BE under afl-qemu-trace + live fuzzer_stats evidence.

CONTAINER_NAME="${CONTAINER_NAME:-griffin_starrocks_overlay_smoke}"
IMAGE_NAME="${IMAGE_NAME:-griffin_starrocks}"
WAIT_SECONDS="${WAIT_SECONDS:-90}"
POLL_SECONDS="${POLL_SECONDS:-5}"
VERIFY_GROWTH="${VERIFY_GROWTH:-1}"
GROWTH_WAIT_SECONDS="${GROWTH_WAIT_SECONDS:-45}"
MIN_EXECS_DELTA="${MIN_EXECS_DELTA:-100}"
MIN_EDGES_FOUND="${MIN_EDGES_FOUND:-20}"
VERIFY_SQL="${VERIFY_SQL:-1}"
SQL_PROBE_DSN="${SQL_PROBE_DSN:-dsnForFuzzerSelectOnly}"

log() {
  printf '[starrocks-standard-smoke] %s\n' "$*"
}

require_cmd() {
  command -v "$1" >/dev/null 2>&1 || {
    echo "missing command: $1" >&2
    exit 1
  }
}

de() {
  docker exec "${CONTAINER_NAME}" bash -lc "$1"
}

read_stat() {
  local key="$1"
  de "grep -E '^${key}[[:space:]]*:' /workspace/fuzzing/fuzz_out_dir/default/fuzzer_stats | tail -n 1 | awk -F: '{gsub(/^[[:space:]]+|[[:space:]]+$/, \"\", \$2); print \$2}'"
}

read_fuzz_pane_metric() {
  local label="$1"
  local pattern="$2"
  de "tmux capture-pane -pt fuzz:0.0 -S -200 | tr -cd '\11\12\15\40-\176' | sed -n 's/.*${pattern}[[:space:]]*:[[:space:]]*\\([0-9][0-9]*\\).*/\\1/p' | tail -n 1"
}

print_sample() {
  local label="$1"
  local run_time execs_done execs_per_sec corpus_count edges_found bitmap_cvg last_update pane_total_execs pane_corpus_count

  run_time="$(read_stat run_time || true)"
  execs_done="$(read_stat execs_done || true)"
  execs_per_sec="$(read_stat execs_per_sec || true)"
  corpus_count="$(read_stat corpus_count || true)"
  edges_found="$(read_stat edges_found || true)"
  bitmap_cvg="$(read_stat bitmap_cvg || true)"
  last_update="$(read_stat last_update || true)"
  pane_total_execs="$(read_fuzz_pane_metric "${label}" 'total execs' || true)"
  pane_corpus_count="$(read_fuzz_pane_metric "${label}" 'corpus count' || true)"

  printf '%s_run_time      : %s\n' "${label}" "${run_time:-}"
  printf '%s_execs_done    : %s\n' "${label}" "${execs_done:-}"
  printf '%s_execs_per_sec : %s\n' "${label}" "${execs_per_sec:-}"
  printf '%s_corpus_count  : %s\n' "${label}" "${corpus_count:-}"
  printf '%s_edges_found   : %s\n' "${label}" "${edges_found:-}"
  printf '%s_bitmap_cvg    : %s\n' "${label}" "${bitmap_cvg:-}"
  printf '%s_last_update   : %s\n' "${label}" "${last_update:-}"
  printf '%s_pane_total_execs : %s\n' "${label}" "${pane_total_execs:-}"
  printf '%s_pane_corpus_count: %s\n' "${label}" "${pane_corpus_count:-}"
}

verify_live_process_chain() {
  de "pgrep -f 'StarRocksFE' >/dev/null 2>&1" &&
  de "pgrep -f 'afl-qemu-trace .*starrocks_be' >/dev/null 2>&1" &&
  de "pgrep -f 'afl-fuzz' >/dev/null 2>&1"
}

container_running() {
  docker ps --format '{{.Names}}' | grep -qx "${CONTAINER_NAME}"
}

wait_for_ready() {
  local waited=0
  while ((waited < WAIT_SECONDS)); do
    if verify_live_process_chain &&
       de "test -f /workspace/fuzzing/fuzz_out_dir/default/fuzzer_stats"; then
      return 0
    fi
    sleep "${POLL_SECONDS}"
    waited=$((waited + POLL_SECONDS))
  done
  return 1
}

verify_growth() {
  local initial_execs initial_edges current_execs current_edges execs_delta
  local initial_pane_execs current_pane_execs pane_execs_delta

  if [[ "${VERIFY_GROWTH}" != "1" ]]; then
    log "growth verification disabled"
    return 0
  fi

  initial_execs="$(read_stat execs_done || true)"
  initial_edges="$(read_stat edges_found || true)"
  initial_pane_execs="$(read_fuzz_pane_metric initial 'total execs' || true)"

  [[ "${initial_execs}" =~ ^[0-9]+$ ]] || {
    echo "invalid initial execs_done: ${initial_execs}" >&2
    return 1
  }
  [[ "${initial_edges}" =~ ^[0-9]+$ ]] || {
    echo "invalid initial edges_found: ${initial_edges}" >&2
    return 1
  }

  log "growth verification window ${GROWTH_WAIT_SECONDS}s"
  print_sample "initial"
  sleep "${GROWTH_WAIT_SECONDS}"

  verify_live_process_chain || {
    echo "standard process chain is no longer alive during growth check" >&2
    return 1
  }

  current_execs="$(read_stat execs_done || true)"
  current_edges="$(read_stat edges_found || true)"
  current_pane_execs="$(read_fuzz_pane_metric followup 'total execs' || true)"

  [[ "${current_execs}" =~ ^[0-9]+$ ]] || {
    echo "invalid current execs_done: ${current_execs}" >&2
    return 1
  }
  [[ "${current_edges}" =~ ^[0-9]+$ ]] || {
    echo "invalid current edges_found: ${current_edges}" >&2
    return 1
  }

  execs_delta=$((current_execs - initial_execs))
  pane_execs_delta=-1
  if [[ "${initial_pane_execs}" =~ ^[0-9]+$ ]] && [[ "${current_pane_execs}" =~ ^[0-9]+$ ]]; then
    pane_execs_delta=$((current_pane_execs - initial_pane_execs))
  fi
  print_sample "followup"
  printf 'growth_execs_delta : %s\n' "${execs_delta}"
  printf 'growth_pane_execs_delta : %s\n' "${pane_execs_delta}"

  if (( execs_delta < MIN_EXECS_DELTA )) && (( pane_execs_delta < MIN_EXECS_DELTA )); then
    echo "exec counters did not grow enough: fuzzer_stats_delta=${execs_delta} pane_delta=${pane_execs_delta} min=${MIN_EXECS_DELTA}" >&2
    return 1
  fi

  if (( current_edges < MIN_EDGES_FOUND )); then
    echo "edges_found too small: current=${current_edges} min=${MIN_EDGES_FOUND}" >&2
    return 1
  fi
}

verify_sql_path() {
  if [[ "${VERIFY_SQL}" != "1" ]]; then
    log "sql verification disabled"
    return 0
  fi

  log "sql verification via isql dsn=${SQL_PROBE_DSN}"
  de "printf 'SHOW BACKENDS;\nSELECT 1;\nquit;\n' | ODBCINI=/workspace/configs/odbc.ini isql -v ${SQL_PROBE_DSN} >/tmp/starrocks_sql_probe.out 2>&1"

  de "grep -q 'Alive' /tmp/starrocks_sql_probe.out"
  de "grep -q '| true' /tmp/starrocks_sql_probe.out"
  de "grep -q '| 1  |' /tmp/starrocks_sql_probe.out"

  printf 'sql_probe        : %s\n' "ok"
}

print_summary() {
  log "container summary"
  docker inspect "${CONTAINER_NAME}" \
    --format 'Path={{.Path}} Args={{json .Args}} Init={{json .HostConfig.Init}}'

  printf 'target_mode        : %s\n' "standard_start_all_qemu"
  de "printf '== pid1 ==\n'; ps -p 1 -o pid,ppid,stat,cmd"
  de "printf '\n== processes ==\n'; ps -eo pid,ppid,stat,etime,cmd --sort=pid | grep -E 'tini|afl-fuzz|afl-qemu-trace|attaching_all_child|autodriver_odbc_v5_aflpp|java' | grep -v grep || true"
  de "printf '\n== fuzzer_stats ==\n'; grep -E '^(start_time|run_time|execs_done|execs_per_sec|corpus_count|edges_found|bitmap_cvg|last_find|last_update)' /workspace/fuzzing/fuzz_out_dir/default/fuzzer_stats || true"
  de "printf '\n== sql probe ==\n'; cat /tmp/starrocks_sql_probe.out || true"
  de "printf '\n== plot_data tail ==\n'; tail -n 10 /workspace/fuzzing/fuzz_out_dir/default/plot_data || true"
  de "printf '\n== reset trace tail ==\n'; tail -n 80 /workspace/logs/starrocks_reset_trace.log || true"
  de "printf '\n== zombie count ==\n'; ps -eo stat= | awk '\$1 ~ /^Z/ {n++} END {print n+0}'"
}

main() {
  require_cmd docker

  log "recreate container ${CONTAINER_NAME} from ${IMAGE_NAME}"
  docker rm -f "${CONTAINER_NAME}" >/dev/null 2>&1 || true
  docker run -d --name "${CONTAINER_NAME}" "${IMAGE_NAME}" bash -lc 'sleep infinity' >/dev/null

  container_running || {
    echo "failed to start container: ${CONTAINER_NAME}" >&2
    exit 1
  }

  log "start standard Griffin fuzz path"
  de "set -euo pipefail; \
      export GRIFFIN_CONTAINER=1; \
      rm -rf /workspace/fuzzing/fuzz_out_dir; \
      mkdir -p /workspace/fuzzing/fuzz_out_dir /workspace/logs; \
      : > /workspace/logs/starrocks_reset_trace.log; \
      /workspace/scripts/start_all.sh >/tmp/starrocks_start_all.out 2>/tmp/starrocks_start_all.err"

  if ! wait_for_ready; then
    log "standard path did not become ready within ${WAIT_SECONDS}s"
    de "printf '== start_all stderr ==\n'; tail -n 120 /tmp/starrocks_start_all.err || true"
    de "printf '\n== fuzz pane ==\n'; tmux capture-pane -pt fuzz:0.0 -S -160 || true"
    de "printf '\n== reset trace ==\n'; tail -n 160 /workspace/logs/starrocks_reset_trace.log || true"
    exit 1
  fi

  if ! verify_growth; then
    log "growth verification failed"
    de "printf '== start_all stderr ==\n'; tail -n 120 /tmp/starrocks_start_all.err || true"
    de "printf '\n== fuzz pane ==\n'; tmux capture-pane -pt fuzz:0.0 -S -160 || true"
    de "printf '\n== reset trace ==\n'; tail -n 160 /workspace/logs/starrocks_reset_trace.log || true"
    de "printf '\n== fuzzer_stats ==\n'; cat /workspace/fuzzing/fuzz_out_dir/default/fuzzer_stats || true"
    exit 1
  fi

  if ! verify_sql_path; then
    log "sql verification failed"
    de "printf '== sql probe ==\n'; cat /tmp/starrocks_sql_probe.out || true"
    de "printf '\n== reset trace ==\n'; tail -n 160 /workspace/logs/starrocks_reset_trace.log || true"
    exit 1
  fi

  print_summary
}

main "$@"
