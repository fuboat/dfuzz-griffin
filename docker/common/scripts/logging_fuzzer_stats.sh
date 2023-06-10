#!/bin/bash

[[ -n $GRIFFIN_CONTAINER ]] || { echo "the script should run in griffin docker container."; exit 1; }

log_dir=/workspace/fuzzerStatLogging/

mkdir -p "$log_dir"

do_log() {
    id=$(ls "${log_dir}" | wc -l)
    filePathToSave=/workspace/fuzzerStatLogging/log_$(printf "%06d" "$id")_$(date +"%Y%m%d_%Hh%Mm%Ss")
    cp /workspace/fuzzing/fuzz_out_dir/default/fuzzer_stats "$filePathToSave"
}

for ((i=0;i<600;++i))
do
    sleep 1s
    do_log
done

while true
do
    sleep 1m
    do_log
done
