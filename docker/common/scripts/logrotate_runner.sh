#!/bin/bash

set -euo pipefail

[[ -n "${GRIFFIN_CONTAINER:-}" ]] || {
  echo "the script should run in griffin docker container."
  exit 1
}

logrotate_conf=/workspace/configs/logrotate.conf
[[ -f "$logrotate_conf" ]] || {
  echo "logrotate config is missing: $logrotate_conf" >&2
  exit 1
}

if [[ -w "$logrotate_conf" ]]; then
  chown root "$logrotate_conf" 2>/dev/null || true
  chmod 600 "$logrotate_conf" 2>/dev/null || true
fi

while true; do
  logrotate "$logrotate_conf"
  sleep 5
done
