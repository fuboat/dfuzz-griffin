#!/bin/bash

set -e

d="$1"
rndname="$2"

if [[ ! -d $d ]]; then
    echo "'$d' is not a dir."
    exit 1
fi

if [[ -z "$rndname" ]]; then
    echo "Please set $2 as rndname."
    exit 1
fi

c_name=griffin_duckdb_testBugs_"$rndname"
docker run --privileged -itd -m 50G --shm-size=5G --name "$c_name" griffin_duckdb
docker cp "$d" "$c_name":/bugs
docker exec -it "$c_name" bash -c '
tmux new-session -t testing -d
tmux send-keys -t testing "source /workspace/base_env.sh" C-m \
"source /workspace/env.sh" C-m \
"set +e" C-m \
"for x in /bugs/*; do cat """\$x""" | /workspace/scripts/testt; done" C-m
'

# "ulimit -s 10000000" C-m \

# bash: grep "#0 " $(grep "_ZN6duckdb19ParameterDescriptor8SetValueEm\|__cxa_throw_bad_array_new_length" /workspace/logSaved -L -r) --binary-files=text
# fish: grep "#0 " (grep "_ZN6duckdb19ParameterDescriptor8SetValueEm\|__cxa_throw_bad_array_new_length\|debug_force_external\|DEBUG_FORCE_EXTERNAL" /workspace/logSaved -L -r | string split " ") --binary-files=text