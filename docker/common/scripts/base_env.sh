#!/bin/bash
# This script should be at /workspace/scripts/base_env.sh

set -euo pipefail

[[ -n "${GRIFFIN_CONTAINER:-}" ]] || { echo "the script should run in griffin docker container."; exit 1; }

export GRIFFIN_AFLPP_PATH="${GRIFFIN_AFLPP_PATH:-/workspace/binaries/AFLplusplus_modified/}"
export GRIFFIN_LOG_PATH="${GRIFFIN_LOG_PATH:-/workspace/logs/griffin.log}"
export GRIFFIN_INPUT_PATH="${GRIFFIN_INPUT_PATH:-/workspace/seeds/}"
export GRIFFIN_OUTPUT_PATH="${GRIFFIN_OUTPUT_PATH:-/workspace/fuzzing/fuzz_out_dir/}"
export SQLSIM_TESTCASE_OUTPUT_PATH="${SQLSIM_TESTCASE_OUTPUT_PATH:-$GRIFFIN_LOG_PATH}"
export SCRIPT_AFTER_FORCE_EXIT="${SCRIPT_AFTER_FORCE_EXIT:-/workspace/scripts/script_after_force_exit.sh}"
export OUTPUT_PATH_OF_FORCE_EXIT="${OUTPUT_PATH_OF_FORCE_EXIT:-$GRIFFIN_LOG_PATH}"
export AFL_MAP_SIZE="${AFL_MAP_SIZE:-8388608}"
mkdir -m 777 -p /workspace/
mkdir -m 777 -p "$(dirname "$GRIFFIN_LOG_PATH")"
mkdir -m 777 -p "$(dirname "$GRIFFIN_OUTPUT_PATH")"
ln -sf /workspace/configs/odbc.ini /root/.odbc.ini
touch "$GRIFFIN_LOG_PATH"
chmod 777 "$GRIFFIN_LOG_PATH"

export ASAN_OPTIONS=abort_on_error=1:detect_leaks=0:malloc_context_size=0:symbolize=0:allocator_may_return_null=1:detect_odr_violation=0:handle_segv=0:handle_sigbus=0:handle_abort=0:handle_sigfpe=0:handle_sigill=0
