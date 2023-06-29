#!/bin/bash

rndname="$1"

if [[ -z $rndname ]]
then
    echo "set \$1 as the rndname."
    exit 1
fi

SCRIPT_DIR=$(dirname -- "$(readlink -f -- "$0")")
start_script="$SCRIPT_DIR"/../../common/host_scripts/fuzz_dbms_with_specific_seeds.sh
seeds_parent_dir="$SCRIPT_DIR"/../../metadata_collector/
squirrelDbs="sqlite
postgres
mysql"

squirrelDbs="mysql"

for ((x=1; x<=1; ++x))
do

    for squirrelDb in $squirrelDbs
    do
    "$start_script" \
    --dbms monetdb  \
    --input "$seeds_parent_dir"/input-set_for_squirrel/"$squirrelDb"_default/ \
    --rndname squirrel_default_"$squirrelDb"_"$rndname"_"$x" \
    --docker_params "-e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelDb.so \
    -e SQUIRREL_DISABLE_MERGE=1"

    "$start_script" \
    --dbms monetdb  \
    --cmin \
    --input "$seeds_parent_dir"/input-set_for_squirrel/openai_"$squirrelDb"2monetdb/ \
    --rndname squirrel_nomerge_initlib_"$squirrelDb"_"$rndname"_"$x" \
    --docker_params "-e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelDb.so \
    -e SQUIRREL_DISABLE_MERGE=1"

    "$start_script" \
    --dbms monetdb  \
    --cmin \
    --input "$seeds_parent_dir"/input-set_for_squirrel/openai_"$squirrelDb"2monetdb/ \
    --rndname squirrel_nomerge_noinitlib_"$squirrelDb"_"$rndname"_"$x" \
    --docker_params "-e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelDb.so \
    -e SQUIRREL_DISABLE_MERGE=1 -e SQUIRREL_DISABLE_INIT_LIB=1"


    "$start_script" \
    --dbms monetdb  \
    --cmin \
    --input "$seeds_parent_dir"/input-set_for_squirrel/openai_"$squirrelDb"2monetdb/ \
    --rndname squirrel_merge_noinitlib_"$squirrelDb"_"$rndname"_"$x" \
    --docker_params "-e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelDb.so \
    -e SQUIRREL_DISABLE_INIT_LIB=1"

    "$start_script" \
    --dbms monetdb  \
    --cmin \
    --input "$seeds_parent_dir"/input-set_for_squirrel/openai_"$squirrelDb"2monetdb/ \
    --rndname squirrel_merge_initlib_"$squirrelDb"_"$rndname"_"$x" \
    --docker_params "-e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelDb.so"

    done 
done
