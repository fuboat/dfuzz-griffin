#!/bin/bash

export SQUIRREL_CONFIG=/workspace/configs/squirrel.yml
export AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin/custom_mutator/squirrel_dependencies/squirrel_original/squirrel/libsqlite_mutator.so
rm -rf /workspace/seeds
cp -r /workspace/bld_griffin/custom_mutator/squirrel_dependencies/squirrel_original/squirrel/squirrel/data/fuzz_root/input/ /workspace/seeds -r
/workspace/scripts/run_fuzz.sh
