#!/bin/bash

[[ -n $GRIFFIN_CONTAINER ]] || { echo "the script should run in griffin docker container."; exit 1; }

tmux new-session -t logrotate -d
tmux send-keys -t logrotate "/workspace/scripts/logrotate_runner.sh" C-m
tmux new-session -t fuzz -d
tmux send-keys -t fuzz "/workspace/scripts/run_fuzz.sh" C-m
tmux new-session -t afl_stats_log -d
tmux send-keys -t afl_stats_log "/workspace/scripts/logging_fuzzer_stats.sh" C-m
