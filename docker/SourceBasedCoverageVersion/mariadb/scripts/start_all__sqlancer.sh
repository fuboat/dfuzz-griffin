#!/bin/bash

[[ -n $GRIFFIN_CONTAINER ]] || { echo "the script should run in griffin docker container."; exit 1; }

tmux new-session -t logrotate -d
tmux send-keys -t logrotate "/workspace/scripts/logrotate_runner.sh" C-m
tmux new-session -t sqlancer -d
tmux send-keys -t sqlancer "while true; do timeout 10m /workspace/scripts/run_sqlancer_once.sh; done" C-m
tmux new-session -t profraw -d
tmux send-keys -t profraw "/workspace/scripts/profraw_monitor.sh /root/bin_aflpp/usr/local/mysql/bin/mariadbd" C-m
