#!/bin/bash

set -euo pipefail

[[ -n "${GRIFFIN_CONTAINER:-}" ]] || {
  echo "the script should run in griffin docker container."
  exit 1
}

log_dir=/workspace/fuzzerStatLogging/
mkdir -p "$log_dir"

do_log() {
    local id
    local file_path
    id="$(ls "${log_dir}" | wc -l)"
    file_path="${log_dir}/log_$(printf "%06d" "$id")_$(date +"%Y%m%d_%Hh%Mm%Ss")"
    cp /workspace/fuzzing/fuzz_out_dir/default/fuzzer_stats "$file_path" 2>/dev/null || true
}

for ((i=0;i<600;++i)); do
    sleep 1s
    do_log
done

while true; do
    sleep 1m
    do_log
done
