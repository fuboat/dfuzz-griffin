#!/bin/bash

dbms="$1"

if [[ -z $dbms ]]
then
    echo "Please set \$1 as the dbms name."
    exit 1    
fi

for x in $(docker ps -a --format "{{.Names}}" | grep griffin_"$dbms"_)
do
    mkdir -p "$x"
    mkdir -p ./"$x"/fuzzing/fuzz_out_dir/default/
    docker cp "$x":/workspace/logSaved ./"$x"/
    # docker cp "$x":/workspace/fuzzing/fuzz_out_dir/default/crashes   ./"$x"/fuzzing/fuzz_out_dir/default/
    # docker cp "$x":/workspace/fuzzing/fuzz_out_dir/default/plot_data ./"$x"/fuzzing/fuzz_out_dir/default/ 
    # docker cp "$x":/workspace/fuzzing/fuzz_out_dir/default/cmdline   ./"$x"/fuzzing/fuzz_out_dir/default/
    # docker cp "$x":/workspace/fuzzing/fuzz_out_dir/default/fuzz_bitmap ./"$x"/fuzzing/fuzz_out_dir/default/
    # docker cp "$x":/workspace/fuzzing/fuzz_out_dir/default/fuzzer_setup ./"$x"/fuzzing/fuzz_out_dir/default/ 
    # docker cp "$x":/workspace/fuzzing/fuzz_out_dir/default/fuzzer_stats ./"$x"/fuzzing/fuzz_out_dir/default/
    docker cp "$x":/workspace/fuzzing/fuzz_out_dir/default/          ./"$x"/fuzzing/fuzz_out_dir/ 
    docker cp "$x":/workspace/fuzzerStatLogging ./"$x"/

    rm $(find "$x" -name core)
done
