#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage:
  monitor_docker_container.sh --container NAME [--rounds N] [--interval SEC]
                              [--fuzzer-stats PATH] [--queue-dir PATH]
                              [--proc-pattern REGEX] [--proc-scope MODE]
                              [--top N]

Required:
  --container NAME     Running Docker container name

Optional:
  --rounds N           Number of samples to collect (default: 3)
  --interval SEC       Seconds between samples (default: 10)
  --fuzzer-stats PATH  Path inside container to fuzzer_stats
                       (default: /workspace/fuzzing/fuzz_out_dir/default/fuzzer_stats)
  --queue-dir PATH     Path inside container to AFL queue directory
                       (default: /workspace/fuzzing/fuzz_out_dir/default/queue)
  --proc-pattern REGEX Egrep pattern for process snapshots
                       (default: afl-fuzz|autodriver_odbc|my_[0-9]+|mysqld)
  --proc-scope MODE    `filtered` or `all` process snapshots
                       (default: filtered)
  --top N              Max process rows shown per sample (default: 12)
  -h, --help           Show this help
EOF
}

die() {
  echo "$*" >&2
  exit 1
}

container=""
rounds=3
interval=10
fuzzer_stats="/workspace/fuzzing/fuzz_out_dir/default/fuzzer_stats"
queue_dir="/workspace/fuzzing/fuzz_out_dir/default/queue"
proc_pattern='afl-fuzz|autodriver_odbc|my_[0-9]+|mysqld'
proc_scope="filtered"
top_n=12

while [[ $# -gt 0 ]]; do
  case "$1" in
    --container)
      container="${2:-}"
      shift 2
      ;;
    --rounds)
      rounds="${2:-}"
      shift 2
      ;;
    --interval)
      interval="${2:-}"
      shift 2
      ;;
    --fuzzer-stats)
      fuzzer_stats="${2:-}"
      shift 2
      ;;
    --queue-dir)
      queue_dir="${2:-}"
      shift 2
      ;;
    --proc-pattern)
      proc_pattern="${2:-}"
      shift 2
      ;;
    --proc-scope)
      proc_scope="${2:-}"
      shift 2
      ;;
    --top)
      top_n="${2:-}"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      usage >&2
      die "Unknown argument: $1"
      ;;
  esac
done

[[ -n "$container" ]] || {
  usage >&2
  die "--container is required"
}

[[ "$rounds" =~ ^[0-9]+$ ]] && [[ "$rounds" -ge 1 ]] || die "--rounds must be a positive integer"
[[ "$interval" =~ ^[0-9]+$ ]] && [[ "$interval" -ge 0 ]] || die "--interval must be a non-negative integer"
[[ "$top_n" =~ ^[0-9]+$ ]] && [[ "$top_n" -ge 1 ]] || die "--top must be a positive integer"
[[ "$proc_scope" == "filtered" || "$proc_scope" == "all" ]] || die "--proc-scope must be filtered or all"

command -v docker >/dev/null 2>&1 || die "docker is required"
docker info >/dev/null 2>&1 || die "docker daemon is not reachable"
docker inspect "$container" >/dev/null 2>&1 || die "container not found: $container"

container_state="$(docker inspect --format '{{.State.Status}}' "$container")"
[[ "$container_state" == "running" ]] || die "container is not running: $container ($container_state)"

container_image="$(docker inspect --format '{{.Config.Image}}' "$container")"
container_started="$(docker inspect --format '{{.State.StartedAt}}' "$container")"

docker_exec_sh() {
  local script="$1"
  docker exec "$container" sh -lc "$script"
}

read_stat_value() {
  local key="$1"
  docker_exec_sh "if [ -f '$fuzzer_stats' ]; then awk -F: '/^${key}[[:space:]]*:/{gsub(/ /, \"\", \$2); print \$2}' '$fuzzer_stats'; fi" | tr -d '\r'
}

read_queue_count() {
  docker_exec_sh "if [ -d '$queue_dir' ]; then find '$queue_dir' -maxdepth 1 -type f -name 'id:*' | wc -l; else echo 0; fi" | tr -d '[:space:]\r'
}

print_container_env() {
  docker_exec_sh "printf 'AFL_CUSTOM_MUTATOR_LIBRARY=%s\n' \"\${AFL_CUSTOM_MUTATOR_LIBRARY:-}\"; \
                  printf 'SQLSIM_FUZZ_DSN_TARGET=%s\n' \"\${SQLSIM_FUZZ_DSN_TARGET:-}\"; \
                  printf 'AFL_MAP_SIZE=%s\n' \"\${AFL_MAP_SIZE:-}\""
}

print_process_totals() {
  docker_exec_sh "ps -eo comm=,%cpu=,rss= | \
    awk '{cpu[\$1]+=\$2; rss[\$1]+=\$3; cnt[\$1]++} END {for (k in cnt) printf \"%-20s count=%-4d cpu=%-8.1f rss_kb=%-10d\n\", k, cnt[k], cpu[k], rss[k]}' | \
    sort -k3,3nr | head -n '$top_n'"
}

print_process_snapshot() {
  if [[ "$proc_scope" == "all" ]]; then
    docker_exec_sh "ps -eo pid,ppid,comm,%cpu,%mem,rss,args --sort=-%cpu | head -n $((top_n + 1))"
  else
    docker_exec_sh "ps -eo pid,ppid,comm,%cpu,%mem,rss,args --sort=-%cpu | \
      awk 'NR == 1 || \$0 ~ /$proc_pattern/' | head -n $((top_n + 1)) || true"
  fi
}

print_stats_block() {
  docker_exec_sh "if [ -f '$fuzzer_stats' ]; then egrep '^(execs_done|execs_per_sec|corpus_count|corpus_found|stability|bitmap_cvg|total_edges)[[:space:]]*:' '$fuzzer_stats' || true; fi"
}

to_int() {
  local value="${1:-0}"
  value="${value%%.*}"
  if [[ "$value" =~ ^-?[0-9]+$ ]]; then
    printf '%s\n' "$value"
  else
    printf '0\n'
  fi
}

echo "Container: $container"
echo "Image:     $container_image"
echo "State:     $container_state"
echo "Started:   $container_started"
echo "Rounds:    $rounds"
echo "Interval:  ${interval}s"
echo "Stats:     $fuzzer_stats"
echo "Queue:     $queue_dir"
echo "Scope:     $proc_scope"
echo "Top rows:  $top_n"
echo "Pattern:   $proc_pattern"
echo
echo "**Environment**"
print_container_env || true
echo

start_execs_done="$(read_stat_value execs_done)"
start_execs_done="${start_execs_done:-0}"
start_queue_count="$(read_queue_count)"
start_queue_count="${start_queue_count:-0}"

for ((i = 1; i <= rounds; ++i)); do
  echo "**Sample $i/$rounds**"
  echo "Timestamp: $(date -u +'%Y-%m-%dT%H:%M:%SZ')"
  print_stats_block || true
  echo "queue_count      : $(read_queue_count)"
  echo "process_totals_by_comm:"
  print_process_totals || true
  echo "process_snapshot:"
  print_process_snapshot || true
  echo
  if (( i < rounds )) && (( interval > 0 )); then
    sleep "$interval"
  fi
done

end_execs_done="$(read_stat_value execs_done)"
end_execs_done="${end_execs_done:-0}"
end_queue_count="$(read_queue_count)"
end_queue_count="${end_queue_count:-0}"

start_execs_done_i="$(to_int "$start_execs_done")"
end_execs_done_i="$(to_int "$end_execs_done")"
start_queue_count_i="$(to_int "$start_queue_count")"
end_queue_count_i="$(to_int "$end_queue_count")"

echo "**Summary**"
echo "execs_done_start : $start_execs_done_i"
echo "execs_done_end   : $end_execs_done_i"
echo "execs_done_delta : $((end_execs_done_i - start_execs_done_i))"
echo "queue_start      : $start_queue_count_i"
echo "queue_end        : $end_queue_count_i"
echo "queue_delta      : $((end_queue_count_i - start_queue_count_i))"
