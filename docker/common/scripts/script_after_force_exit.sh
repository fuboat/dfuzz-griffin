#!/bin/bash

set -euo pipefail

[[ -n "${GRIFFIN_CONTAINER:-}" ]] || { echo "the script should run in griffin docker container."; exit 1; }

unset LD_PRELOAD
unset LD_LIBRARY_PATH

log_dir_parent=/workspace/logSaved/

mkdir -m 777 -p "${log_dir_parent}"

id=$(ls "${log_dir_parent}" | wc -l)

# save current logs
log_dir=/workspace/logSaved/id_$(printf "%06d" "$id")_$(date +"%Y%m%d_%Hh%Mm%Ss")
mkdir -m 777 -p "$log_dir"/
cp /workspace/logs/* "$log_dir"/ 2>/dev/null || true

# clean existing logs
for x in /workspace/logs/*; do
    [[ -e "$x" ]] || continue
    cat /dev/null > "$x"
done
