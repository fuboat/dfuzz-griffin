#!/bin/bash

monitor_binary="$1"

if [[ -z "$monitor_binary" ]]
then
    echo "please set 1st parameter as monitor_binary."
    exit 1
fi

output_dir="/root/profraw_monitor/"
mkdir -p "$output_dir"

sleep_ms=60000

while true
do
    profdata_file_name="$output_dir"/$(printf "%04dm" "$m").profdata

    llvm-profdata-12 merge \
    -sparse /root/*.profdata* \
    -o "$profdata_file_name"

    llvm-profdata-12 merge \
    -sparse /root/*.profraw* \
    -o "$profdata_file_name"

    llvm-profdata-12 merge \
    -sparse /root/*.profdata* /root/*.profraw* \
    -o "$profdata_file_name"

    bash /workspace/scripts/profraw_error_cleaner.sh

    echo -n $(date -d "today" +"%Y%m%d%H%M%S")" " >> "$output_dir"/log
    llvm-cov-12 report "$monitor_binary" --instr-profile="$profdata_file_name" | tail -1 >> "$output_dir"/log

    cp "$profdata_file_name" /root/

    sleep $(printf "%.10f\n" "$sleep_ms"e-3)

done
