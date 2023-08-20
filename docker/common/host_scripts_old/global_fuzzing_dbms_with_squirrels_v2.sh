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

#    -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
#    -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
#    -e SQUIRREL_LIMIT_MUTATE_COUNT=1 \
#    -e SQUIRREL_BOTH_MERGE_AND_UNMERGE=1 \
#    -e SQUIRREL_ENTRIE_PARSE_LIMIT=1

# squirrelDbs="mysql"

squirrelVersion="sqlite"
# if [[ "$dbms" == "clickhouse" ]]
# then
#     squirrelVersion="mysql"    
# fi

for ((x=1; x<=1; ++x))
do

    ####################################################################################
    ### the default version of Squirrel. No merge. Use the seeds of Squirrel itself. ###
    ####################################################################################

    # --input "$seeds_parent_dir"/input-set/official_sqlite/ \
    # --input "$seeds_parent_dir"/input-set/official_postgres/ \
    # --input "$seeds_parent_dir"/input-set/official_mysql/ \
    # --cmin \

    # --input "$seeds_parent_dir"/input-set_with_zero/sqlite/ \
    # --input "$seeds_parent_dir"/input-set_with_zero/postgres/ \
    # --input "$seeds_parent_dir"/input-set_with_zero/mysql/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/sqlite_default \

    "$start_script" \
    --dbms "$dbms"  \
    --input "$seeds_parent_dir"/input-set_with_zero/$squirrelVersion/ \
    $extraFlag \
    --rndname mix_squirrel_default_noinitlib_"$rndname"_"$x" \
    --docker_params " \
    -e SQUIRREL_DISABLE_INIT_LIB=1 \
    -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    -e SQUIRREL_DISABLE_MERGE=1 \
    -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

    ####################################################################################
    ### the default version of Squirrel. No merge. Strict limit the parsable.        ###
    ####################################################################################

    "$start_script" \
    --dbms "$dbms"  \
    --input "$seeds_parent_dir"/input-set_with_zero/$squirrelVersion/ \
    $extraFlag \
    --rndname mix_squirrel_default_noinitlib_strict_"$rndname"_"$x" \
    --docker_params " \
    -e SQUIRREL_DISABLE_INIT_LIB=1 \
    -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    -e SQUIRREL_DISABLE_MERGE=1 \
    -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    -e SQUIRREL_ENTRIE_PARSE_LIMIT=1"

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

    # --cmin \

    "$start_script" \
    --dbms "$dbms"  \
    --input "$seeds_parent_dir"/input-set_for_squirrel/openai_sqlite2"$dbms"/ \
    --input "$seeds_parent_dir"/input-set_for_squirrel/openai_postgres2"$dbms"/ \
    --input "$seeds_parent_dir"/input-set_for_squirrel/openai_mysql2"$dbms"/ \
    $extraFlag \
    --rndname mix_squirrel_merge_noinitlib_"$rndname"_nodryrun_"$x" \
    --docker_params " \
    -e SQUIRREL_DISABLE_INIT_LIB=1 \
    -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

    #####################################################
    ### Squirrel with the compatible seeds. No merge. ###
    #####################################################

    "$start_script" \
    --dbms "$dbms"  \
    --input "$seeds_parent_dir"/input-set_for_squirrel/openai_sqlite2"$dbms"_unvalidated/ \
    --input "$seeds_parent_dir"/input-set_for_squirrel/openai_postgres2"$dbms"_unvalidated/ \
    --input "$seeds_parent_dir"/input-set_for_squirrel/openai_mysql2"$dbms"_unvalidated/ \
    $extraFlag \
    --rndname mix_squirrel_nomerge_noinitlib_"$rndname"_nodryrun_"$x" \
    --docker_params " \
    -e SQUIRREL_DISABLE_INIT_LIB=1 \
    -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    -e SQUIRREL_DISABLE_MERGE=1 \
    -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

    ####################################
    ### Griffin with original seeds. ###
    ####################################

    # --input "$seeds_parent_dir"/input-set_with_zero/sqlite/ \
    # --input "$seeds_parent_dir"/input-set_with_zero/postgres/ \
    # --input "$seeds_parent_dir"/input-set_with_zero/mysql/ \

    # --input "$seeds_parent_dir"/input-set/official_sqlite/ \
    # --input "$seeds_parent_dir"/input-set/official_postgres/ \
    # --input "$seeds_parent_dir"/input-set/official_mysql/ \

    # --input "$seeds_parent_dir"/input-set/official_sqlite/ \

    "$start_script" \
    --dbms "$dbms"  \
    --input "$seeds_parent_dir"/input-set_with_zero/sqlite/ \
    --rndname mix_griffin_origin_"$rndname"_"$x" \
    $extraFlag \
    --docker_params " -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"
    ######################################
    ### Griffin with compatible seeds. ###
    ######################################

    "$start_script" \
    --dbms "$dbms"  \
    --input "$seeds_parent_dir"/input-set/openai_sqlite2"$dbms"/ \
    --input "$seeds_parent_dir"/input-set/openai_postgres2"$dbms"/ \
    --input "$seeds_parent_dir"/input-set/openai_mysql2"$dbms"/ \
    $extraFlag \
    --rndname mix_griffin_transfer_"$rndname"_"$x" \
    --docker_params " -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"
done
