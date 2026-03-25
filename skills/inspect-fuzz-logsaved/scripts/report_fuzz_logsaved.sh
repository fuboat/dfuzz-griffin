#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'USAGE'
Usage:
  report_fuzz_logsaved.sh [--container NAME]... [--pattern REGEX] [--all] [--detail] [--top N]

Options:
  --container NAME   Container name to inspect (repeatable).
  --pattern REGEX    Container name regex. Default: ^griffin_
  --all              Select containers from docker ps -a (include stopped containers).
  --detail           Print per-container top #0 functions after the summary table.
  --top N            Top N functions for --detail mode. Default: 8.
  -h, --help         Show help.

Examples:
  # Compare two specific containers
  report_fuzz_logsaved.sh \
    --container griffin_mariadb_official-squirrel-mysql-single-select-projtrim-fixed-175147 \
    --container griffin_mariadb_official-squirrel-mysql-single-select-notrim-fixed-175135

  # Compare all running griffin containers
  report_fuzz_logsaved.sh --pattern '^griffin_'

  # Compare all griffin containers, including stopped ones
  report_fuzz_logsaved.sh --all
USAGE
}

require_cmd() {
  command -v "$1" >/dev/null 2>&1 || {
    echo "Missing required command: $1" >&2
    exit 1
  }
}

containers=()
pattern='^griffin_'
include_all=0
detail=0
top_n=8

while [[ $# -gt 0 ]]; do
  case "$1" in
    --container)
      [[ $# -ge 2 ]] || { echo "--container requires a value" >&2; exit 1; }
      containers+=("$2")
      shift 2
      ;;
    --pattern)
      [[ $# -ge 2 ]] || { echo "--pattern requires a value" >&2; exit 1; }
      pattern="$2"
      shift 2
      ;;
    --all)
      include_all=1
      shift
      ;;
    --detail)
      detail=1
      shift
      ;;
    --top)
      [[ $# -ge 2 ]] || { echo "--top requires a value" >&2; exit 1; }
      top_n="$2"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown argument: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

require_cmd docker
require_cmd grep
require_cmd sed
require_cmd sort
require_cmd find

if [[ ${#containers[@]} -eq 0 ]]; then
  if [[ $include_all -eq 1 ]]; then
    mapfile -t containers < <(docker ps -a --format '{{.Names}}' | grep -E "$pattern" || true)
  else
    mapfile -t containers < <(docker ps --format '{{.Names}}' | grep -E "$pattern" || true)
  fi
fi

if [[ ${#containers[@]} -eq 0 ]]; then
  echo "No containers matched." >&2
  exit 1
fi

report_tsv=$(mktemp)
printf "container\tstatus\trun_time\texecs_done\texecs_per_sec\tcorpus_count\tedges_found\tsaved_crashes\tsaved_hangs\tcycles_done\tpending_total\tpending_favs\tcrash_files\tafl_fuzz_count\tautodriver_count\tlogSaved\tlogSaved_files\thash0_total\thash0_unique_func\n" > "$report_tsv"

running_for_detail=()

for c in "${containers[@]}"; do
  if ! docker ps -a --format '{{.Names}}' | grep -qx "$c"; then
    printf "%s\tCONTAINER_NOT_FOUND\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\n" "$c" >> "$report_tsv"
    continue
  fi

  if ! docker ps --format '{{.Names}}' | grep -qx "$c"; then
    printf "%s\tNOT_RUNNING\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\n" "$c" >> "$report_tsv"
    continue
  fi

  row=$(docker exec "$c" bash -lc '
    set -euo pipefail
    stats="/workspace/fuzzing/fuzz_out_dir/default/fuzzer_stats"
    crash_dir="/workspace/fuzzing/fuzz_out_dir/default/crashes"
    logsaved="/workspace/logSaved"

    get_stat() {
      local k="$1"
      if [[ -f "$stats" ]]; then
        grep -m1 -E "^${k}[[:space:]]*:" "$stats" | sed -E "s/^[^:]+:[[:space:]]*//" || true
      fi
    }

    run_time=$(get_stat run_time)
    execs_done=$(get_stat execs_done)
    execs_per_sec=$(get_stat execs_per_sec)
    corpus_count=$(get_stat corpus_count)
    edges_found=$(get_stat edges_found)
    saved_crashes=$(get_stat saved_crashes)
    saved_hangs=$(get_stat saved_hangs)
    cycles_done=$(get_stat cycles_done)
    pending_total=$(get_stat pending_total)
    pending_favs=$(get_stat pending_favs)

    afl_fuzz_count=$(pgrep -c afl-fuzz || true)
    autodriver_count=$(pgrep -c autodriver_odbc_v5_aflpp || true)

    crash_files=0
    if [[ -d "$crash_dir" ]]; then
      crash_files=$(find "$crash_dir" -maxdepth 1 -type f ! -name README.txt | wc -l)
    fi

    log_saved="NOT_CREATED"
    log_saved_files=""
    hash0_total=""
    hash0_unique_func=""

    if [[ -d "$logsaved" ]]; then
      log_saved="EXISTS"
      log_saved_files=$(find "$logsaved" -type f | wc -l)
      tmp=$(mktemp)
      grep -R -a "#0" "$logsaved" 2>/dev/null | sed -E "s/^.*#0 +//" > "$tmp" || true
      hash0_total=$(wc -l < "$tmp")
      hash0_unique_func=$(sed -n -E "s/^0x[0-9a-fA-F]+[[:space:]]+\(([^+ )]+).*/\1/p" "$tmp" | sort -u | wc -l)
      rm -f "$tmp"
    fi

    printf "RUNNING\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n" \
      "${run_time:-}" "${execs_done:-}" "${execs_per_sec:-}" "${corpus_count:-}" "${edges_found:-}" \
      "${saved_crashes:-}" "${saved_hangs:-}" "${cycles_done:-}" "${pending_total:-}" "${pending_favs:-}" \
      "${crash_files:-0}" "${afl_fuzz_count:-0}" "${autodriver_count:-0}" "$log_saved" \
      "${log_saved_files:-}" "${hash0_total:-}" "${hash0_unique_func:-}"
  ')

  printf "%s\t%s\n" "$c" "$row" >> "$report_tsv"
  running_for_detail+=("$c")
done

if command -v column >/dev/null 2>&1; then
  column -t -s $'\t' "$report_tsv"
else
  cat "$report_tsv"
fi

if [[ $detail -eq 1 ]]; then
  echo
  echo "### top #0 functions"
  for c in "${running_for_detail[@]}"; do
    echo "--- $c ---"
    docker exec "$c" bash -lc '
      logsaved="/workspace/logSaved"
      if [[ ! -d "$logsaved" ]]; then
        echo "logSaved=NOT_CREATED"
        exit 0
      fi
      grep -R -a "#0" "$logsaved" 2>/dev/null \
        | sed -E "s/^.*#0 +//" \
        | sed -n -E "s/^0x[0-9a-fA-F]+[[:space:]]+\(([^+ )]+).*/\1/p" \
        | sort | uniq -c | sort -nr | head -n "'$top_n'" || true
    '
  done
fi

rm -f "$report_tsv"
