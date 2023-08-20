#!/bin/bash

rndname="$1"
dbms="$2"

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

SCRIPT_DIR=$(dirname -- "$(readlink -f -- "$0")")
start_script="$SCRIPT_DIR"/../../common/host_scripts/fuzz_dbms_with_specific_seeds.sh
seeds_parent_dir="$SCRIPT_DIR"/../../metadata_collector/
squirrelDbs="postgres
sqlite
mysql"

#    -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
#    -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
#    -e SQUIRREL_LIMIT_MUTATE_COUNT=1 \
#    -e SQUIRREL_BOTH_MERGE_AND_UNMERGE=1

# squirrelDbs="mysql"

for ((x=1; x<=1; ++x))
do

    for squirrelDb in $squirrelDbs
    do

    ####################################################################################
    ### the default version of Squirrel. No merge. Use the seeds of Squirrel itself. ###
    ####################################################################################

    "$start_script" \
    --dbms "$dbms"  \
    --input "$seeds_parent_dir"/input-set_for_squirrel/"$squirrelDb"_default/ \
    --rndname squirrel_default_"$squirrelDb"_"$rndname"_"$x" \
    --docker_params " \
    -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelDb.so \
    -e SQUIRREL_DISABLE_MERGE=1"
    
    # "$start_script" \
    # --dbms "$dbms"  \
    # --cmin \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_"$squirrelDb"2"$dbms"/ \
    # --rndname squirrel_merge_initlib_"$squirrelDb"_"$rndname"_nodryrun_cmin_"$x" \
    # --docker_params " \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelDb.so"

    ###############################################
    ### Squirrel with the mutable seeds. Merge. ###
    ###############################################

    "$start_script" \
    --dbms "$dbms"  \
    --input "$seeds_parent_dir"/input-set_for_squirrel/openai_"$squirrelDb"2"$dbms"/ \
    --rndname squirrel_merge_initlib_"$squirrelDb"_"$rndname"_nodryrun_"$x" \
    --docker_params " \
    -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelDb.so"

    #####################################################
    ### Squirrel with the compatible seeds. No merge. ###
    #####################################################

    "$start_script" \
    --dbms "$dbms"  \
    --input "$seeds_parent_dir"/input-set_for_squirrel/openai_"$squirrelDb"2"$dbms"_unvalidated/ \
    --rndname squirrel_nomerge_initlib_"$squirrelDb"_"$rndname"_nodryrun_"$x" \
    --docker_params " \
    -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelDb.so \
    -e SQUIRREL_DISABLE_MERGE=1 \
    -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1"

    ####################################
    ### Griffin with original seeds. ###
    ####################################

    "$start_script" \
    --dbms "$dbms"  \
    --input "$seeds_parent_dir"/input-set_with_zero/"$squirrelDb" \
    --rndname griffin_"$squirrelDb"_origin_"$rndname"_"$x" \
    --docker_params " -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 "

    ######################################
    ### Griffin with compatible seeds. ###
    ######################################

    "$start_script" \
    --dbms "$dbms"  \
    --input "$seeds_parent_dir"/input-set/openai_"$squirrelDb"2"$dbms"/ \
    --rndname griffin_"$squirrelDb"_transfer_"$rndname"_"$x" \
    --docker_params " -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 "

    done 
done
