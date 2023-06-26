#!/bin/bash

rndname="$1"

if [[ -z $rndname ]]
then
    echo "set \$1 as the rndname."
    exit 1
fi

SCRIPT_DIR=$(dirname -- "$(readlink -f -- "$0")")
start_script="$SCRIPT_DIR"/../../common/host_scripts/fuzz_dbms_with_specific_seeds.sh
mysql5_7_42_seeds="$SCRIPT_DIR"/../seeds_5.7.42_for_squirrel

for ((x=1; x<=1; ++x))
do

"$start_script" \
    --dbms mysql57 \
    --cmin \
    --input "$mysql5_7_42_seeds" \
    --rndname squirrel_origin_"$rndname" \
    --docker_params "-e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_mysql.so \
-e SQUIRREL_DISABLE_MERGE=1"

"$start_script" \
    --dbms mysql57 \
    --cmin \
    --input "$mysql5_7_42_seeds" \
    --rndname squirrel_merge_"$rndname" \
    --docker_params "-e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_mysql.so"

"$start_script" \
    --dbms mysql57 \
    --cmin \
    --input "$mysql5_7_42_seeds" \
    --rndname squirrel_merge_noinitlib_"$rndname" \
    --docker_params "-e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_mysql.so \
-e SQUIRREL_DISABLE_INIT_LIB=1"

done
