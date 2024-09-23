#!/bin/bash

rndname="$1"
dbms="$2"
extraFlag="$3"

if [[ -z $rndname ]]
then
    echo "set \$1 as the rndname."
    exit 1
fi

if [[ -z $dbms ]]
then
    echo "set \$2 as the dbms."
    exit 1
fi

if [[ -z $extraFlag ]]
then
    echo "set \$3 as the extra flag."
    exit 1
fi

SCRIPT_DIR=$(dirname -- "$(readlink -f -- "$0")")
start_script="$SCRIPT_DIR"/../../common/host_scripts/fuzz_dbms_with_specific_seeds.sh
seeds_parent_dir="$SCRIPT_DIR"/../../metadata_collector/
squirrelDbs="postgres
sqlite
mysql"

squirrelVersion="sqlite"

"$start_script" \
--dbms "$dbms"  \
--input "$seeds_parent_dir"/input-set_for_squirrel/official_"$dbms" \
$extraFlag \
--rndname pure_squirrel_merge_sedar_and_official_initlib_"$rndname"_nodryrun \
--docker_params " \
-e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
-e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
-e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
-e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

"$start_script" \
--dbms "$dbms"  \
--input "$seeds_parent_dir"/input-set/officials_to_griffin_compatible/official_"$dbms" \
$extraFlag \
--rndname mix_griffin_sedar_and_official_"$rndname" \
--docker_params " -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1"
