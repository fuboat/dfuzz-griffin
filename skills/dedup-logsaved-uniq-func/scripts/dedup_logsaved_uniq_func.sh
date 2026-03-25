#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'USAGE'
Usage:
  dedup_logsaved_uniq_func.sh [--container NAME]... [--pattern REGEX] [--all] [--dry-run] [--logsaved-path PATH]

Options:
  --container NAME     Container name to process (repeatable).
  --pattern REGEX      Container name regex. Default: ^griffin_
  --all                Select containers from `docker ps -a` (includes stopped containers in report).
  --dry-run            Do not delete files; only report what would be deleted.
  --logsaved-path PATH Path to logSaved directory inside container. Default: /workspace/logSaved
  -h, --help           Show this help.

Behavior:
  - Keep at most one file per parsed #0 top-frame function (uniq_func).
  - Delete duplicates of the same uniq_func.
  - Delete files without a parseable #0 function.
  - Only RUNNING containers are modified. NOT_RUNNING/NOT_FOUND are reported and skipped.

Examples:
  # Dry-run one container
  dedup_logsaved_uniq_func.sh \
    --container griffin_mariadb_mut10x-sqsst-mariadb-180105 \
    --dry-run

  # Apply dedup to one container
  dedup_logsaved_uniq_func.sh \
    --container griffin_mariadb_mut10x-sqsst-mariadb-180105

  # Apply dedup to all griffin containers
  dedup_logsaved_uniq_func.sh --all

  # Apply dedup to all matching containers
  dedup_logsaved_uniq_func.sh --all --pattern 'griffin_(mariadb|mysql)_.*'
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
dry_run=0
logsaved_path='/workspace/logSaved'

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
    --dry-run)
      dry_run=1
      shift
      ;;
    --logsaved-path)
      [[ $# -ge 2 ]] || { echo "--logsaved-path requires a value" >&2; exit 1; }
      logsaved_path="$2"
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
require_cmd wc
require_cmd awk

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
printf "container\tstatus\tmode\tbefore_files\tbefore_size\tafter_files\tafter_size\tkept_unique_func\tremoved_dup\tremoved_no_hash0\tremoved_total\tlogsaved_path\n" > "$report_tsv"

for c in "${containers[@]}"; do
  if ! docker ps -a --format '{{.Names}}' | grep -qx "$c"; then
    printf "%s\tCONTAINER_NOT_FOUND\t\t\t\t\t\t\t\t\t\t%s\n" "$c" "$logsaved_path" >> "$report_tsv"
    continue
  fi

  if ! docker ps --format '{{.Names}}' | grep -qx "$c"; then
    printf "%s\tNOT_RUNNING\t\t\t\t\t\t\t\t\t\t%s\n" "$c" "$logsaved_path" >> "$report_tsv"
    continue
  fi

  row=$(docker exec -e LOGSAVED_PATH="$logsaved_path" -e DRY_RUN="$dry_run" "$c" bash -lc '
    set -euo pipefail

    logsaved_path="${LOGSAVED_PATH:-/workspace/logSaved}"
    dry_run="${DRY_RUN:-0}"
    mode="APPLY"
    if [[ "$dry_run" == "1" ]]; then
      mode="DRY_RUN"
    fi

    if [[ ! -d "$logsaved_path" ]]; then
      printf "LOGSAVED_NOT_FOUND\t%s\t0\t0B\t0\t0B\t0\t0\t0\t0\t%s\n" "$mode" "$logsaved_path"
      exit 0
    fi

    before_files=$(find "$logsaved_path" -type f | wc -l)
    before_size=$(du -sh "$logsaved_path" 2>/dev/null | awk "{print \$1}")

    declare -A seen=()
    kept_unique_func=0
    removed_dup=0
    removed_no_hash0=0

    while IFS= read -r -d "" f; do
      hash0_line="$(grep -a -m1 "#0" "$f" 2>/dev/null || true)"
      uniq_func="$(printf "%s\n" "$hash0_line" | sed -E "s/^.*#0 +//" | sed -n -E "s/^0x[0-9a-fA-F]+[[:space:]]+\(([^+ )]+).*/\1/p")"

      if [[ -z "$uniq_func" ]]; then
        if [[ "$dry_run" == "1" ]]; then
          ((removed_no_hash0+=1))
        else
          rm -f -- "$f"
          ((removed_no_hash0+=1))
        fi
        continue
      fi

      if [[ -z "${seen[$uniq_func]+x}" ]]; then
        seen[$uniq_func]=1
        ((kept_unique_func+=1))
      else
        if [[ "$dry_run" == "1" ]]; then
          ((removed_dup+=1))
        else
          rm -f -- "$f"
          ((removed_dup+=1))
        fi
      fi
    done < <(find "$logsaved_path" -type f -print0 | sort -z)

    if [[ "$dry_run" == "1" ]]; then
      after_files="$before_files"
      after_size="${before_size:-0B}"
    else
      after_files=$(find "$logsaved_path" -type f | wc -l)
      after_size=$(du -sh "$logsaved_path" 2>/dev/null | awk "{print \$1}")
    fi

    removed_total=$((removed_dup + removed_no_hash0))

    printf "DONE\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n" \
      "$mode" "$before_files" "${before_size:-0B}" "$after_files" "${after_size:-0B}" \
      "$kept_unique_func" "$removed_dup" "$removed_no_hash0" "$removed_total" "$logsaved_path"
  ')

  printf "%s\t%s\n" "$c" "$row" >> "$report_tsv"
done

if command -v column >/dev/null 2>&1; then
  column -t -s $'\t' "$report_tsv"
else
  cat "$report_tsv"
fi

rm -f "$report_tsv"
