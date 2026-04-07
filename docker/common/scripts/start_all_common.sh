#!/bin/bash

set -euo pipefail

[[ -n "${GRIFFIN_CONTAINER:-}" ]] || { echo "the script should run in griffin docker container."; exit 1; }

if [[ -f /workspace/scripts/env.sh ]]; then
    # start_all-specific cleanup knobs belong to each DB's env.sh.
    source /workspace/scripts/env.sh
fi

kill_pattern() {
    local pattern="$1"
    local tries="${2:-30}"
    local sleep_sec="${3:-0.2}"
    local i

    for ((i = 0; i < tries; ++i)); do
        if ! pgrep -f "$pattern" >/dev/null 2>&1; then
            return 0
        fi
        pkill -9 -f "$pattern" >/dev/null 2>&1 || true
        sleep "$sleep_sec"
    done
    return 0
}

kill_name() {
    local name="$1"
    local tries="${2:-30}"
    local sleep_sec="${3:-0.2}"
    local i

    for ((i = 0; i < tries; ++i)); do
        if ! pgrep -x "$name" >/dev/null 2>&1; then
            return 0
        fi
        pkill -9 -x "$name" >/dev/null 2>&1 || true
        sleep "$sleep_sec"
    done
    return 0
}

cleanup_previous_sessions_and_processes() {
    local item

    tmux kill-server >/dev/null 2>&1 || true

    kill_pattern "/workspace/scripts/run_fuzz.sh"
    kill_pattern "/workspace/scripts/logging_fuzzer_stats.sh"
    kill_pattern "/workspace/scripts/logrotate_runner.sh"
    kill_pattern "/workspace/binaries/AFLplusplus_modified/afl-fuzz"
    kill_pattern "/root/AFLplusplus/afl-fuzz"
    kill_pattern "/workspace/binaries/attaching_all_child"

    kill_name "afl-fuzz"
    kill_name "autodriver_odbc_v5_aflpp"

    if [[ -n "${GRIFFIN_START_ALL_EXTRA_PATTERNS:-}" ]]; then
        while IFS= read -r item; do
            [[ -n "$item" ]] || continue
            kill_pattern "$item"
        done <<< "${GRIFFIN_START_ALL_EXTRA_PATTERNS}"
    fi

    if [[ -n "${GRIFFIN_START_ALL_EXTRA_NAMES:-}" ]]; then
        for item in ${GRIFFIN_START_ALL_EXTRA_NAMES}; do
            kill_name "$item"
        done
    fi

    if [[ -n "${GRIFFIN_START_ALL_RM_FILES:-}" ]]; then
        rm -f ${GRIFFIN_START_ALL_RM_FILES}
    fi

    if [[ -n "${GRIFFIN_START_ALL_RM_DIRS:-}" ]]; then
        rm -rf ${GRIFFIN_START_ALL_RM_DIRS}
    fi
}

start_or_replace_session() {
    local session_name="$1"
    local command="$2"

    if tmux has-session -t "${session_name}" 2>/dev/null; then
        tmux kill-session -t "${session_name}"
    fi

    tmux new-session -d -s "${session_name}"
    tmux send-keys -t "${session_name}:0.0" "${command}" C-m
}

cleanup_previous_sessions_and_processes

start_or_replace_session logrotate "/workspace/scripts/logrotate_runner.sh"
start_or_replace_session fuzz "/workspace/scripts/run_fuzz.sh"
start_or_replace_session afl_stats_log "/workspace/scripts/logging_fuzzer_stats.sh"
