#!/bin/bash

for x in $(docker ps -a --format "{{.Names}}" | grep griffin_duckdb_)
do
    mkdir -p ./"$x"/fuzzing/fuzz_out_dir/default/
    docker cp "$x":/workspace/fuzzing/fuzz_out_dir/default/crashes ./"$x"/fuzzing/fuzz_out_dir/default/
    docker cp "$x":/workspace/fuzzerStatLogging ./"$x"/
done
