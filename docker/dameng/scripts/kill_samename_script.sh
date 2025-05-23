#!/bin/bash

# 获取当前脚本的文件名（不带路径）
SCRIPT_NAME="$(basename "$0")"

echo "Kill all processes with the same name as $SCRIPT_NAME, except itself and its parent process."

# 获取当前脚本自身的进程号
CURRENT_PID="$$"
# 获取当前脚本的父进程号
PARENT_PID="$PPID"

# 查找所有与脚本同名的进程，并逐一结束（排除自身和父进程）
for pid in $(pgrep -f "$SCRIPT_NAME"); do
    if [ "$pid" -ne "$CURRENT_PID" ] && [ "$pid" -ne "$PARENT_PID" ]; then
        echo "Killing process $pid"
        kill -9 "$pid"
    fi
done