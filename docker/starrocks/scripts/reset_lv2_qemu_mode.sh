#!/bin/bash

set -euo pipefail

trace_log="${STARROCKS_RESET_TRACE_LOG:-/workspace/logs/starrocks_reset_trace.log}"
mkdir -p "$(dirname "${trace_log}")"

trace() {
  printf '%s [pid=%s ppid=%s] [starrocks-reset-lv2] %s\n' \
    "$(date -u '+%Y-%m-%d %H:%M:%S.%3N')" "$$" "$PPID" "$*" >>"${trace_log}"
}

source /workspace/scripts/env.sh

trace "level2 reset: force restart FE + qemu BE"
pkill -9 -f "afl-qemu-trace .*starrocks_be|starrocks_be|StarRocksFE|com.starrocks.StarRocksFE" >/dev/null 2>&1 || true
sleep 1

rm -f "${STARROCKS_FE_HOME}/bin/fe.pid" "${STARROCKS_BE_HOME}/bin/be.pid" >/dev/null 2>&1 || true

exec env STARROCKS_FORCE_RESTART_FE=1 /workspace/scripts/reset_lv1_qemu_mode.sh
