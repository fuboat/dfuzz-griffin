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

for ((x=1; x<=7; ++x))
do

###############################################
# Part 1                                      #
###############################################

    # --input "$seeds_parent_dir"/input-set/official_sqlite/ \
    # --input "$seeds_parent_dir"/input-set/official_postgres/ \
    # --input "$seeds_parent_dir"/input-set/official_mysql/ \
    # --cmin \

    # --input "$seeds_parent_dir"/input-set_with_zero/sqlite/ \
    # --input "$seeds_parent_dir"/input-set_with_zero/postgres/ \
    # --input "$seeds_parent_dir"/input-set_with_zero/mysql/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/sqlite_default \

    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/sqlite_default/ \
    # $extraFlag \
    # --rndname pure_squirrel_default_initlib_"$rndname"_"$x" \
    # --docker_params " \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQUIRREL_CONFIG=/workspace/configs/squirrel.yml \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin/custom_mutator/squirrel_dependencies/squirrel_original/squirrel/libsqlite_mutator.so \
    # -e SQUIRREL_DISABLE_MERGE=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/sqlite_default/ \
    # --input "$seeds_parent_dir"/input-set/officials/official_"$dbms" \
    # $extraFlag \
    # --rndname pure_squirrel_default_and_official_initlib_"$rndname"_"$x" \
    # --docker_params " \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQUIRREL_CONFIG=/workspace/configs/squirrel.yml \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin/custom_mutator/squirrel_dependencies/squirrel_original/squirrel/libsqlite_mutator.so \
    # -e SQUIRREL_DISABLE_MERGE=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set/officials/official_"$dbms" \
    # $extraFlag \
    # --rndname pure_squirrel_official_initlib_"$rndname"_"$x" \
    # --docker_params " \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQUIRREL_CONFIG=/workspace/configs/squirrel.yml \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin/custom_mutator/squirrel_dependencies/squirrel_original/squirrel/libsqlite_mutator.so \
    # -e SQUIRREL_DISABLE_MERGE=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

###############################################
# Part 2                                      #
###############################################

    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_with_zero/sqlite/ \
    # --input "$seeds_parent_dir"/input-set_with_zero/postgres/ \
    # --input "$seeds_parent_dir"/input-set_with_zero/mysql/ \
    # $extraFlag \
    # --rndname pure_squirrel_otherones_initlib_"$rndname"_"$x" \
    # --docker_params " \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQUIRREL_CONFIG=/workspace/configs/squirrel.yml \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin/custom_mutator/squirrel_dependencies/squirrel_original/squirrel/libsqlite_mutator.so \
    # -e SQUIRREL_DISABLE_MERGE=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_with_zero/sqlite/ \
    # --input "$seeds_parent_dir"/input-set_with_zero/postgres/ \
    # --input "$seeds_parent_dir"/input-set_with_zero/mysql/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/sqlite_default/ \
    # $extraFlag \
    # --rndname pure_squirrel_default_and_otherones_official_initlib_"$rndname"_"$x" \
    # --docker_params " \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQUIRREL_CONFIG=/workspace/configs/squirrel.yml \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin/custom_mutator/squirrel_dependencies/squirrel_original/squirrel/libsqlite_mutator.so \
    # -e SQUIRREL_DISABLE_MERGE=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

###############################################
# Part 5                                      #
###############################################

    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_mysql2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/official_"$dbms" \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/sqlite_default \
    # $extraFlag \
    # --rndname pure_squirrel_merge_sedar_and_official_initlib_"$rndname"_nodryrun_"$x" \
    # --docker_params " \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_mysql2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/sqlite_default \
    # $extraFlag \
    # --rndname pure_squirrel_merge_sedar_initlib_"$rndname"_nodryrun_"$x" \
    # --docker_params " \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

###############################################
# Part 8                                      #
###############################################

    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_mysql2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/sqlite_default \
    # --cmin \
    # $extraFlag \
    # --rndname pure_squirrel_merge_sedar_cmin_initlib_"$rndname"_nodryrun_"$x" \
    # --docker_params " \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

###############################################
# Part 9                                      #
###############################################

    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_mysql2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/sqlite_default \
    # --cmin \
    # $extraFlag \
    # --rndname pure_squirrel_merge_sedar_cmin_noinitlib_"$rndname"_nodryrun_"$x" \
    # --docker_params " \
    # -e SQUIRREL_DISABLE_INIT_LIB=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

###############################################
# Part 7                                      #
###############################################

    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_mysql2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/officials_to_griffin_compatible/official_"$dbms" \
    # $extraFlag \
    # --rndname mix_griffin_sedar_and_official_"$rndname"_"$x" \
    # --docker_params " -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1"

###############################################
# Part 10                                     #
###############################################

    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_mysql2"$dbms"/ \
    # --cmin \
    # $extraFlag \
    # --rndname pure_squirrel_merge_sedar_cmin_noinitlib_noshuffle_queue_"$rndname"_nodryrun_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQUIRREL_DISABLE_INIT_LIB=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

###############################################
# Part 11                                     #
###############################################

    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_mysql2"$dbms"/ \
    # --cmin \
    # $extraFlag \
    # --rndname pure_squirrel_merge_sedar_cmin_initlib_noshuffle_queue_"$rndname"_nodryrun_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

###############################################
# Part 12                                     #
###############################################

    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/sqlite_default/ \
    # $extraFlag \
    # --rndname pure_squirrel_merge_sedar_cmin_initlib_noshuffle_queue_"$rndname"_"$x" \
    # --docker_params " \
    # -e SQUIRREL_CONFIG=/workspace/configs/squirrel.yml \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin/custom_mutator/squirrel_dependencies/squirrel_original/squirrel/libsqlite_mutator.so"

###############################################
# Part 13                                     #
###############################################

    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_mysql2"$dbms"/ \
    # $extraFlag \
    # --rndname repeat_squirrel_merge_sedar_initlib_"$rndname"_nodryrun_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

# if [[ "$dbms" == "clickhouse" ]]
# then
#     "$start_script" \
#     --dbms "$dbms"  \
#     --input "$seeds_parent_dir"/input-set_for_squirrel/openai_sqlite2"$dbms"/ \
#     --input "$seeds_parent_dir"/input-set_for_squirrel/openai_postgres2"$dbms"/ \
#     --input "$seeds_parent_dir"/input-set_for_squirrel/openai_mysql2"$dbms"/ \
#     $extraFlag \
#     --rndname repeat_squirrel_merge_sedar_initlib_"$rndname"_mysql_nodryrun_"$x" \
#     --docker_params " \
#     -e NO_AFL_SHUFFLE_QUEUE=1 \
#     -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
#     -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_mysql.so \
#     -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
#     -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"
# fi

###############################################
# Part 14                                     #
###############################################

    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_mysql2"$dbms"/ \
    # $extraFlag \
    # --rndname repeat_griffin_sedar_"$rndname"_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

###############################################
# Part 15                                     #
###############################################

    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_mysql2"$dbms"/ \
    # $extraFlag \
    # --rndname repeat_griffin_sedar_fuzzCnt100_"$rndname"_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQLSIM_FUZZ_COUNT=100"

    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_mysql2"$dbms"/ \
    # $extraFlag \
    # --rndname repeat_griffin_sedar_rmSemErr_"$rndname"_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQLSIM_REMOVE_SEMANTIC_ERROR_STMT=1"

    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_mysql2"$dbms"/ \
    # $extraFlag \
    # --rndname repeat_griffin_sedar_fuzzCnt100_rmSemErr_"$rndname"_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQLSIM_FUZZ_COUNT=100 \
    # -e SQLSIM_REMOVE_SEMANTIC_ERROR_STMT=1"

#########################################
# Part 16                               #
#########################################

    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_with_zero/sqlite/ \
    # $extraFlag \
    # --rndname repeat_griffin_sqliteZero_"$rndname"_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set/officials_to_griffin_compatible/official_sqlite \
    # $extraFlag \
    # --rndname repeat_griffin_sqliteGriffinInner_"$rndname"_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_with_zero/sqlite/ \
    # --input "$seeds_parent_dir"/input-set_with_zero/mysql/ \
    # --input "$seeds_parent_dir"/input-set_with_zero/postgres/ \
    # $extraFlag \
    # --rndname repeat_griffin_origin_"$rndname"_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

#########################################
# Part 17                               #
#########################################

# if [[ "$dbms" == "clickhouse" ]]
# then

#     "$start_script" \
#     --dbms "$dbms"  \
#     --input "$seeds_parent_dir"/input-set_for_squirrel/openai_sqlite2"$dbms"/ \
#     --input "$seeds_parent_dir"/input-set_for_squirrel/openai_postgres2"$dbms"/ \
#     --input "$seeds_parent_dir"/input-set_for_squirrel/openai_mysql2"$dbms"/ \
#     --input "$seeds_parent_dir"/input-set/openai_sqlite2"$dbms"/ \
#     --input "$seeds_parent_dir"/input-set/openai_postgres2"$dbms"/ \
#     --input "$seeds_parent_dir"/input-set/openai_mysql2"$dbms"/ \
#     $extraFlag \
#     --rndname repeat_squirrel_merge_sedar_noinitlib_withTrans_"$rndname"_nodryrun_"$x" \
#     --docker_params " \
#     -e NO_AFL_SHUFFLE_QUEUE=1 \
#     -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
#     -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_sqlite.so \
#     -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
#     -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

#     "$start_script" \
#     --dbms "$dbms"  \
#     --input "$seeds_parent_dir"/input-set_for_squirrel/openai_sqlite2"$dbms"/ \
#     --input "$seeds_parent_dir"/input-set_for_squirrel/openai_postgres2"$dbms"/ \
#     --input "$seeds_parent_dir"/input-set_for_squirrel/openai_mysql2"$dbms"/ \
#     $extraFlag \
#     --rndname repeat_squirrel_merge_sedar_noinitlib_"$rndname"_mysql_nodryrun_"$x" \
#     --docker_params " \
#     -e NO_AFL_SHUFFLE_QUEUE=1 \
#     -e SQUIRREL_DISABLE_INIT_LIB=1 \
#     -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
#     -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_mysql.so \
#     -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
#     -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"
# fi

#########################################
# Part 18                               #
#########################################

    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/sqlite_default/ \
    # $extraFlag \
    # --rndname repeat_squirrel_default_initlib_"$rndname"_"$x" \
    # --docker_params " \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQUIRREL_CONFIG=/workspace/configs/squirrel.yml \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin/custom_mutator/squirrel_dependencies/squirrel_original/squirrel/libsqlite_mutator.so \
    # -e SQUIRREL_DISABLE_MERGE=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_with_zero/sqlite/ \
    # --input "$seeds_parent_dir"/input-set_with_zero/postgres/ \
    # --input "$seeds_parent_dir"/input-set_with_zero/mysql/ \
    # $extraFlag \
    # --rndname repeat_squirrel_otherones_initlib_"$rndname"_"$x" \
    # --docker_params " \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQUIRREL_CONFIG=/workspace/configs/squirrel.yml \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin/custom_mutator/squirrel_dependencies/squirrel_original/squirrel/libsqlite_mutator.so \
    # -e SQUIRREL_DISABLE_MERGE=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

#########################################
# Part 19                               #
#########################################

    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_with_zero/sqlite/ \
    # $extraFlag \
    # --rndname repeat_griffin_sqliteZero_"$rndname"_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set/officials_to_griffin_compatible/official_sqlite \
    # $extraFlag \
    # --rndname repeat_griffin_sqliteGriffinInner_"$rndname"_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

#########################################
# Part 20                               #
#########################################

    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set/officials_to_griffin_compatible/official_"$dbms"/ \
    # $extraFlag \
    # --rndname repeat_griffin_native_"$rndname"_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set/officials_to_griffin_compatible/official_"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_mysql2"$dbms"/ \
    # $extraFlag \
    # --rndname repeat_griffin_nativeAndSedar_"$rndname"_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

#########################################
# Part 21                               #
#########################################

#     "$start_script" \
#     --dbms "$dbms"  \
#     --input "$seeds_parent_dir"/input-set_for_squirrel/official_"$dbms" \
#     $extraFlag \
#     --rndname repeat_squirrel_merge_native_initlib_"$rndname"_nodryrun_"$x" \
#     --docker_params " \
#     -e NO_AFL_SHUFFLE_QUEUE=1 \
#     -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
#     -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
#     -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
#     -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

# if [[ "$dbms" == "clickhouse" ]]
# then
#     "$start_script" \
#     --dbms "$dbms"  \
#     --input "$seeds_parent_dir"/input-set_for_squirrel/official_"$dbms" \
#     $extraFlag \
#     --rndname repeat_squirrel_merge_native_initlib_"$rndname"_mysql_nodryrun_"$x" \
#     --docker_params " \
#     -e NO_AFL_SHUFFLE_QUEUE=1 \
#     -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
#     -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_mysql.so \
#     -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
#     -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"
# fi

#     "$start_script" \
#     --dbms "$dbms"  \
#     --input "$seeds_parent_dir"/input-set_for_squirrel/openai_sqlite2"$dbms"/ \
#     --input "$seeds_parent_dir"/input-set_for_squirrel/openai_postgres2"$dbms"/ \
#     --input "$seeds_parent_dir"/input-set_for_squirrel/openai_mysql2"$dbms"/ \
#     --input "$seeds_parent_dir"/input-set_for_squirrel/official_"$dbms" \
#     $extraFlag \
#     --rndname repeat_squirrel_merge_nativeAndSedar_initlib_"$rndname"_nodryrun_"$x" \
#     --docker_params " \
#     -e NO_AFL_SHUFFLE_QUEUE=1 \
#     -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
#     -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
#     -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
#     -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

# if [[ "$dbms" == "clickhouse" ]]
# then
#     "$start_script" \
#     --dbms "$dbms"  \
#     --input "$seeds_parent_dir"/input-set_for_squirrel/openai_sqlite2"$dbms"/ \
#     --input "$seeds_parent_dir"/input-set_for_squirrel/openai_postgres2"$dbms"/ \
#     --input "$seeds_parent_dir"/input-set_for_squirrel/openai_mysql2"$dbms"/ \
#     --input "$seeds_parent_dir"/input-set_for_squirrel/official_"$dbms" \
#     $extraFlag \
#     --rndname repeat_squirrel_merge_nativeAndSedar_initlib_"$rndname"_mysql_nodryrun_"$x" \
#     --docker_params " \
#     -e NO_AFL_SHUFFLE_QUEUE=1 \
#     -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
#     -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_mysql.so \
#     -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
#     -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"
# fi

#########################################
# Part 22                               #
#########################################

    # ## native
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set/officials_to_griffin_compatible/official_"$dbms"/ \
    # $extraFlag \
    # --rndname repeat_griffin_native_"$rndname"_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

    # native_dir="/var/lib/docker/fuzz_out_dir/repeat_griffin_nativeToSedar_""$rndname""_""$x""/native/"
    # sedar_dir="/var/lib/docker/fuzz_out_dir/repeat_griffin_nativeToSedar_""$rndname""_""$x""/sedar/"
    # mkdir -p "$native_dir"
    # mkdir -p "$sedar_dir"
    # ## native->sedar (native)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set/officials_to_griffin_compatible/official_"$dbms"/ \
    # $extraFlag \
    # --rndname repeat_griffin_nativeToSedar_native_"$rndname"_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $native_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-S default'"

    # ## native->sedar (sedar)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_mysql2"$dbms"/ \
    # $extraFlag \
    # --rndname repeat_griffin_nativeToSedar_sedar_"$rndname"_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $sedar_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -v $native_dir:/workspace/fuzzing/fuzz_out_dir/native/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-M default'"

    # native_dir="/var/lib/docker/fuzz_out_dir/repeat_griffin_sedarToNative_""$rndname""_""$x""/native/"
    # sedar_dir="/var/lib/docker/fuzz_out_dir/repeat_griffin_sedarToNative_""$rndname""_""$x""/sedar/"
    # mkdir -p "$native_dir"
    # mkdir -p "$sedar_dir"
    # # sedar->native (sedar)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_mysql2"$dbms"/ \
    # $extraFlag \
    # --rndname repeat_griffin_sedarToNative_sedar_"$rndname"_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $sedar_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-S default'"

    # # sedar->native (native)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set/officials_to_griffin_compatible/official_"$dbms"/ \
    # $extraFlag \
    # --rndname repeat_griffin_sedarToNative_native_"$rndname"_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $native_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -v $sedar_dir:/workspace/fuzzing/fuzz_out_dir/sedar/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-M default'"
    
    # native_dir="/var/lib/docker/fuzz_out_dir/repeat_griffin_sedarMixNative_""$rndname""_""$x""/native/"
    # sedar_dir="/var/lib/docker/fuzz_out_dir/repeat_griffin_sedarMixNative_""$rndname""_""$x""/sedar/"
    # mkdir -p "$native_dir"
    # mkdir -p "$sedar_dir"
    # # sedar<->native (sedar)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_mysql2"$dbms"/ \
    # $extraFlag \
    # --rndname repeat_griffin_sedarMixNative_sedar_"$rndname"_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $sedar_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -v $native_dir:/workspace/fuzzing/fuzz_out_dir/native/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-S default'"

    # # sedar<->native (native)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set/officials_to_griffin_compatible/official_"$dbms"/ \
    # $extraFlag \
    # --rndname repeat_griffin_sedarMixNative_native_"$rndname"_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $native_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -v $sedar_dir:/workspace/fuzzing/fuzz_out_dir/sedar/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-S default'"

#########################################
# Part 23                               #
#########################################
    
    # ## native
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/official_"$dbms" \
    # $extraFlag \
    # --rndname repeat_squirrel_merge_native_initlib_"$rndname"_nodryrun_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

    # native_dir="/var/lib/docker/fuzz_out_dir/repeat_squirrel_merge_nativeToSedar_initlib_""$rndname""_nodryrun_$x/native"
    # sedar_dir="/var/lib/docker/fuzz_out_dir/repeat_squirrel_merge_nativeToSedar_initlib_""$rndname""_nodryrun_$x/sedar"
    # mkdir -p "$native_dir"
    # mkdir -p "$sedar_dir"
    # ## native->sedar (native)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/official_"$dbms" \
    # $extraFlag \
    # --rndname repeat_squirrel_merge_nativeToSedar_native_initlib_"$rndname"_nodryrun_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $native_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-S default'"

    # ## native->sedar (sedar)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_mysql2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_mysql2"$dbms"/ \
    # $extraFlag \
    # --rndname repeat_squirrel_merge_nativeToSedar_sedar_initlib_"$rndname"_nodryrun_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $sedar_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -v $native_dir:/workspace/fuzzing/fuzz_out_dir/native/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-M default'"

    # native_dir="/var/lib/docker/fuzz_out_dir/repeat_squirrel_merge_sedarToNative_initlib_""$rndname""_nodryrun_$x/native"
    # sedar_dir="/var/lib/docker/fuzz_out_dir/repeat_squirrel_merge_sedarToNative_initlib_""$rndname""_nodryrun_$x/sedar"
    # mkdir -p "$native_dir"
    # mkdir -p "$sedar_dir"
    # ## sedar->native (sedar)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_mysql2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_mysql2"$dbms"/ \
    # $extraFlag \
    # --rndname repeat_squirrel_merge_sedarToNative_sedar_initlib_"$rndname"_nodryrun_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $sedar_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-S default'"

    # ## sedar->native (native)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/official_"$dbms" \
    # $extraFlag \
    # --rndname repeat_squirrel_merge_sedarToNative_native_initlib_"$rndname"_nodryrun_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $native_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -v $sedar_dir:/workspace/fuzzing/fuzz_out_dir/sedar/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-M default'"

    # native_dir="/var/lib/docker/fuzz_out_dir/repeat_squirrel_merge_sedarMixNative_initlib_""$rndname""_nodryrun_$x/native"
    # sedar_dir="/var/lib/docker/fuzz_out_dir/repeat_squirrel_merge_sedarMixNative_initlib_""$rndname""_nodryrun_$x/sedar"
    # mkdir -p "$native_dir"
    # mkdir -p "$sedar_dir"
    # ## sedar->native (sedar)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_mysql2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_mysql2"$dbms"/ \
    # $extraFlag \
    # --rndname repeat_squirrel_merge_sedarMixNative_sedar_initlib_"$rndname"_nodryrun_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $sedar_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -v $native_dir:/workspace/fuzzing/fuzz_out_dir/native/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-S default'"

    # ## sedar->native (native)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/official_"$dbms" \
    # $extraFlag \
    # --rndname repeat_squirrel_merge_sedarMixNative_native_initlib_"$rndname"_nodryrun_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $native_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -v $sedar_dir:/workspace/fuzzing/fuzz_out_dir/sedar/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-S default'"

#########################################
# Part 24                               #
#########################################

    # native_dir="/var/lib/docker/fuzz_out_dir/repeat_griffin_sedarMixNative_twoMaster_""$rndname""_""$x""/native/"
    # sedar_dir="/var/lib/docker/fuzz_out_dir/repeat_griffin_sedarMixNative_twoMaster_""$rndname""_""$x""/sedar/"
    # mkdir -p "$native_dir"
    # mkdir -p "$sedar_dir"
    # # sedar<->native (sedar)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_mysql2"$dbms"/ \
    # $extraFlag \
    # --rndname repeat_griffin_sedarMixNative_twoMaster_sedar_"$rndname"_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $sedar_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -v $native_dir:/workspace/fuzzing/fuzz_out_dir/native/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-M default:1/2'"

    # # sedar<->native (native)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set/officials_to_griffin_compatible/official_"$dbms"/ \
    # $extraFlag \
    # --rndname repeat_griffin_sedarMixNative_twoMaster_native_"$rndname"_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $native_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -v $sedar_dir:/workspace/fuzzing/fuzz_out_dir/sedar/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-M default:2/2'"

##########################
# Part 25                #
##########################

    # native_dir="/var/lib/docker/fuzz_out_dir/repeat_squirrel_merge_sedarMixNative_initlib_twoMaster_""$rndname""_nodryrun_$x/native"
    # sedar_dir="/var/lib/docker/fuzz_out_dir/repeat_squirrel_merge_sedarMixNative_initlib_twoMaster_""$rndname""_nodryrun_$x/sedar"
    # mkdir -p "$native_dir"
    # mkdir -p "$sedar_dir"
    # ## sedar->native (sedar)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_mysql2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_mysql2"$dbms"/ \
    # $extraFlag \
    # --rndname repeat_squirrel_merge_sedarMixNative_sedar_initlib_twoMaster_"$rndname"_nodryrun_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $sedar_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -v $native_dir:/workspace/fuzzing/fuzz_out_dir/native/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-M default:1/2'"

    # ## sedar->native (native)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/official_"$dbms" \
    # $extraFlag \
    # --rndname repeat_squirrel_merge_sedarMixNative_native_initlib_twoMaster_"$rndname"_nodryrun_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $native_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -v $sedar_dir:/workspace/fuzzing/fuzz_out_dir/sedar/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-M default:2/2'"

#########################################
# Part 29                               #
#########################################

    # ## native
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/official_"$dbms" \
    # $extraFlag \
    # --rndname revision_repeat_squirrel_merge_native_initlib_"$rndname"_nodryrun_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE_FAKE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

    # native_dir="/var/lib/docker/fuzz_out_dir/revision_repeat_squirrel_merge_sedarToNative_initlib_""$rndname""_nodryrun_$x/native"
    # sedar_dir="/var/lib/docker/fuzz_out_dir/revision_repeat_squirrel_merge_sedarToNative_initlib_""$rndname""_nodryrun_$x/sedar"
    # mkdir -p "$native_dir"
    # mkdir -p "$sedar_dir"
    # ## sedar->native (sedar)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_mysql2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_mysql2"$dbms"/ \
    # $extraFlag \
    # --rndname revision_repeat_squirrel_merge_sedarToNative_sedar_initlib_"$rndname"_nodryrun_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $sedar_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-S default'"

    # ## sedar->native (native)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/official_"$dbms" \
    # $extraFlag \
    # --rndname revision_repeat_squirrel_merge_sedarToNative_native_initlib_"$rndname"_nodryrun_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $native_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -v $sedar_dir:/workspace/fuzzing/fuzz_out_dir/sedar/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-M default'"

    # native_dir="/var/lib/docker/fuzz_out_dir/revision_repeat_squirrel_merge_sedarMixNative_initlib_""$rndname""_nodryrun_$x/native"
    # sedar_dir="/var/lib/docker/fuzz_out_dir/revision_repeat_squirrel_merge_sedarMixNative_initlib_""$rndname""_nodryrun_$x/sedar"
    # mkdir -p "$native_dir"
    # mkdir -p "$sedar_dir"
    # ## sedar<->native (sedar)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_mysql2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_mysql2"$dbms"/ \
    # $extraFlag \
    # --rndname revision_repeat_squirrel_merge_sedarMixNative_sedar_initlib_"$rndname"_nodryrun_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $sedar_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -v $native_dir:/workspace/fuzzing/fuzz_out_dir/native/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-S default'"

    # ## sedar<->native (native)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/official_"$dbms" \
    # $extraFlag \
    # --rndname revision_repeat_squirrel_merge_sedarMixNative_native_initlib_"$rndname"_nodryrun_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $native_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -v $sedar_dir:/workspace/fuzzing/fuzz_out_dir/sedar/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-S default'"

#########################################
# Part 30                               #
#########################################
    
    # ## native
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/official_"$dbms" \
    # $extraFlag \
    # --rndname revision_repeat_squirrel_merge_native_initlib_"$rndname"_nodryrun_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE_FAKE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

    # native_dir="/var/lib/docker/fuzz_out_dir/repeat_squirrel_merge_nativeToSedar_initlib_""$rndname""_nodryrun_$x/native"
    # sedar_dir="/var/lib/docker/fuzz_out_dir/repeat_squirrel_merge_nativeToSedar_initlib_""$rndname""_nodryrun_$x/sedar"
    # mkdir -p "$native_dir"
    # mkdir -p "$sedar_dir"
    # ## native->sedar (native)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/official_"$dbms" \
    # $extraFlag \
    # --rndname revision_repeat_squirrel_merge_nativeToSedar_native_initlib_"$rndname"_nodryrun_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $native_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-S default'"

    # native_dir="/var/lib/docker/fuzz_out_dir/repeat_squirrel_merge_sedarMixNative_initlib_""$rndname""_nodryrun_$x/native"
    # sedar_dir="/var/lib/docker/fuzz_out_dir/repeat_squirrel_merge_sedarMixNative_initlib_""$rndname""_nodryrun_$x/sedar"
    # mkdir -p "$native_dir"
    # mkdir -p "$sedar_dir"
    # ## sedar<->native (sedar)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_mysql2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_mysql2"$dbms"/ \
    # $extraFlag \
    # --rndname revision_repeat_squirrel_merge_sedarMixNative_sedar_initlib_"$rndname"_nodryrun_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $sedar_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -v $native_dir:/workspace/fuzzing/fuzz_out_dir/native/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-S default'"

    # ## sedar<->native (native)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/official_"$dbms" \
    # $extraFlag \
    # --rndname revision_repeat_squirrel_merge_sedarMixNative_native_initlib_"$rndname"_nodryrun_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $native_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -v $sedar_dir:/workspace/fuzzing/fuzz_out_dir/sedar/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-S default'"

    # native_dir="/var/lib/docker/fuzz_out_dir/repeat_squirrel_merge_sedarMixNative_initlib_twoMaster_""$rndname""_nodryrun_$x/native"
    # sedar_dir="/var/lib/docker/fuzz_out_dir/repeat_squirrel_merge_sedarMixNative_initlib_twoMaster_""$rndname""_nodryrun_$x/sedar"
    # mkdir -p "$native_dir"
    # mkdir -p "$sedar_dir"
    # ## sedar->native (sedar)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_mysql2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_mysql2"$dbms"/ \
    # $extraFlag \
    # --rndname revision_repeat_squirrel_merge_sedarMixNative_sedar_initlib_twoMaster_"$rndname"_nodryrun_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $sedar_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -v $native_dir:/workspace/fuzzing/fuzz_out_dir/native/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-M default:1/2'"

    # ## sedar->native (native)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/official_"$dbms" \
    # $extraFlag \
    # --rndname revision_repeat_squirrel_merge_sedarMixNative_native_initlib_twoMaster_"$rndname"_nodryrun_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $native_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -v $sedar_dir:/workspace/fuzzing/fuzz_out_dir/sedar/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-M default:2/2'"

#########################################
# Part 31                               #
#########################################
    
    # ## native
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set/officials_to_griffin_compatible/official_"$dbms"/ \
    # $extraFlag \
    # --rndname revision_repeat_griffin_native_"$rndname"_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE_FAKE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"
    
    # native_dir="/var/lib/docker/fuzz_out_dir/revision_repeat_griffin_sedarMixNative_""$rndname""_""$x""/native/"
    # sedar_dir="/var/lib/docker/fuzz_out_dir/revision_repeat_griffin_sedarMixNative_""$rndname""_""$x""/sedar/"
    # mkdir -p "$native_dir"
    # mkdir -p "$sedar_dir"
    # # sedar<->native (sedar)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_mysql2"$dbms"/ \
    # $extraFlag \
    # --rndname revision_repeat_griffin_sedarMixNative_sedar_"$rndname"_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $sedar_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -v $native_dir:/workspace/fuzzing/fuzz_out_dir/native/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-S default'"

    # # sedar<->native (native)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set/officials_to_griffin_compatible/official_"$dbms"/ \
    # $extraFlag \
    # --rndname revision_repeat_griffin_sedarMixNative_native_"$rndname"_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $native_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -v $sedar_dir:/workspace/fuzzing/fuzz_out_dir/sedar/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-S default'"

#########################################
# Part 32                               #
#########################################

    # ## native
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set/officials_to_griffin_compatible/official_"$dbms"/ \
    # $extraFlag \
    # --rndname revision_repeat_griffin_native_"$rndname"_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE_FAKE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

    # native_dir="/var/lib/docker/fuzz_out_dir/repeat_griffin_nativeToSedar_""$rndname""_""$x""/native/"
    # sedar_dir="/var/lib/docker/fuzz_out_dir/repeat_griffin_nativeToSedar_""$rndname""_""$x""/sedar/"
    # mkdir -p "$native_dir"
    # mkdir -p "$sedar_dir"
    # ## native->sedar (native)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set/officials_to_griffin_compatible/official_"$dbms"/ \
    # $extraFlag \
    # --rndname revision_repeat_griffin_nativeToSedar_native_"$rndname"_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $native_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-S default'"
    
    # native_dir="/var/lib/docker/fuzz_out_dir/repeat_griffin_sedarMixNative_""$rndname""_""$x""/native/"
    # sedar_dir="/var/lib/docker/fuzz_out_dir/repeat_griffin_sedarMixNative_""$rndname""_""$x""/sedar/"
    # mkdir -p "$native_dir"
    # mkdir -p "$sedar_dir"
    # # sedar<->native (sedar)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_mysql2"$dbms"/ \
    # $extraFlag \
    # --rndname revision_repeat_griffin_sedarMixNative_sedar_"$rndname"_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $sedar_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -v $native_dir:/workspace/fuzzing/fuzz_out_dir/native/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-S default'"

    # # sedar<->native (native)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set/officials_to_griffin_compatible/official_"$dbms"/ \
    # $extraFlag \
    # --rndname revision_repeat_griffin_sedarMixNative_native_"$rndname"_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $native_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -v $sedar_dir:/workspace/fuzzing/fuzz_out_dir/sedar/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-S default'"


#########################################
# Part 33                               #
#########################################

    # ## native
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set/officials_to_griffin_compatible/official_"$dbms"/ \
    # $extraFlag \
    # --rndname revision_repeat_griffin_native_"$rndname"_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE_FAKE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

    
    # native_dir="/var/lib/docker/fuzz_out_dir/revision_repeat_griffin_sedarMixNative_""$rndname""_""$x""/native/"
    # sedar_dir="/var/lib/docker/fuzz_out_dir/revision_repeat_griffin_sedarMixNative_""$rndname""_""$x""/sedar/"
    # mkdir -p "$native_dir"
    # mkdir -p "$sedar_dir"
    # # sedar<->native (sedar)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_mysql2"$dbms"/ \
    # $extraFlag \
    # --rndname revision_repeat_griffin_sedarMixNative_sedar_"$rndname"_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $sedar_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -v $native_dir:/workspace/fuzzing/fuzz_out_dir/native/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-S default'"

    # # sedar<->native (native)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set/officials_to_griffin_compatible/official_"$dbms"/ \
    # $extraFlag \
    # --rndname revision_repeat_griffin_sedarMixNative_native_"$rndname"_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $native_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -v $sedar_dir:/workspace/fuzzing/fuzz_out_dir/sedar/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-S default'"


#########################################
# Part 34                               #
#########################################
    
    # ## native
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/official_"$dbms" \
    # $extraFlag \
    # --rndname revision_repeat_squirrel_merge_native_initlib_"$rndname"_nodryrun_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE_FAKE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

    # ## native mysql
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/official_"$dbms" \
    # $extraFlag \
    # --rndname revision_repeat_squirrel_merge_native_initlib_"$rndname"_mysql_nodryrun_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE_FAKE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_mysql.so \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"


    # native_dir="/var/lib/docker/fuzz_out_dir/revision_repeat_squirrel_merge_sedarToNative_initlib_""$rndname""_nodryrun_$x/native"
    # sedar_dir="/var/lib/docker/fuzz_out_dir/revision_repeat_squirrel_merge_sedarToNative_initlib_""$rndname""_nodryrun_$x/sedar"
    # mkdir -p "$native_dir"
    # mkdir -p "$sedar_dir"
    # ## sedar->native (sedar)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_mysql2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_mysql2"$dbms"/ \
    # $extraFlag \
    # --rndname revision_repeat_squirrel_merge_sedarToNative_sedar_initlib_"$rndname"_nodryrun_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $sedar_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-S default'"

    # ## sedar->native (native)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/official_"$dbms" \
    # $extraFlag \
    # --rndname revision_repeat_squirrel_merge_sedarToNative_native_initlib_"$rndname"_nodryrun_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $native_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -v $sedar_dir:/workspace/fuzzing/fuzz_out_dir/sedar/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-M default'"

    # native_dir="/var/lib/docker/fuzz_out_dir/revision_repeat_squirrel_merge_sedarMixNative_initlib_""$rndname""_nodryrun_$x/native"
    # sedar_dir="/var/lib/docker/fuzz_out_dir/revision_repeat_squirrel_merge_sedarMixNative_initlib_""$rndname""_nodryrun_$x/sedar"
    # mkdir -p "$native_dir"
    # mkdir -p "$sedar_dir"
    # ## sedar<->native (sedar)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/openai_mysql2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_sqlite2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_postgres2"$dbms"/ \
    # --input "$seeds_parent_dir"/input-set/openai_mysql2"$dbms"/ \
    # $extraFlag \
    # --rndname revision_repeat_squirrel_merge_sedarMixNative_sedar_initlib_"$rndname"_mysql_nodryrun_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_mysql.so \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $sedar_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -v $native_dir:/workspace/fuzzing/fuzz_out_dir/native/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-S default'"

    # ## sedar<->native (native)
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set_for_squirrel/official_"$dbms" \
    # $extraFlag \
    # --rndname revision_repeat_squirrel_merge_sedarMixNative_native_initlib_"$rndname"_mysql_nodryrun_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_mysql.so \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -v $native_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    # -v $sedar_dir:/workspace/fuzzing/fuzz_out_dir/sedar/ \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-S default'"

#########################################
# Part 35                               #
#########################################

    # ## native
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set/officials_to_griffin_compatible/official_"$dbms"/ \
    # $extraFlag \
    # --rndname revision_repeat_griffin_native_onShuffle_"$rndname"_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"

    # ## native
    # "$start_script" \
    # --dbms "$dbms"  \
    # --input "$seeds_parent_dir"/input-set/officials_to_griffin_compatible/official_"$dbms"/ \
    # $extraFlag \
    # --rndname revision_repeat_griffin_native_onShuffle_S_"$rndname"_"$x" \
    # --docker_params " \
    # -e NO_AFL_SHUFFLE_QUEUE=1 \
    # -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    # -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    # -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    # -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-S default'"

#########################################
# Part 38,39                            #
#########################################

    ## native
    "$start_script" \
    --dbms "$dbms"  \
    --input "$seeds_parent_dir"/input-set_for_squirrel/official_"$dbms" \
    $extraFlag \
    --rndname revision_repeat_squirrel_merge_native_initlib_"$rndname"_nodryrun_"$x" \
    --docker_params " \
    -e NO_AFL_SHUFFLE_QUEUE=1 \
    -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1"


    native_dir="/var/lib/docker/fuzz_out_dir/revision_repeat_squirrel_merge_sedarMixNative_initlib_""$rndname""_nodryrun_$x/native"
    sedar_dir="/var/lib/docker/fuzz_out_dir/revision_repeat_squirrel_merge_sedarMixNative_initlib_""$rndname""_nodryrun_$x/sedar"
    mkdir -p "$native_dir"
    mkdir -p "$sedar_dir"
    ## sedar<->native (sedar)
    "$start_script" \
    --dbms "$dbms"  \
    --input "$seeds_parent_dir"/input-set_for_squirrel/openai_sqlite2"$dbms"/ \
    --input "$seeds_parent_dir"/input-set_for_squirrel/openai_postgres2"$dbms"/ \
    --input "$seeds_parent_dir"/input-set_for_squirrel/openai_mysql2"$dbms"/ \
    --input "$seeds_parent_dir"/input-set/openai_sqlite2"$dbms"/ \
    --input "$seeds_parent_dir"/input-set/openai_postgres2"$dbms"/ \
    --input "$seeds_parent_dir"/input-set/openai_mysql2"$dbms"/ \
    $extraFlag \
    --rndname revision_repeat_squirrel_merge_sedarMixNative_sedar_initlib_"$rndname"_nodryrun_"$x" \
    --docker_params " \
    -e NO_AFL_SHUFFLE_QUEUE=1 \
    -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    -v $sedar_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    -v $native_dir:/workspace/fuzzing/fuzz_out_dir/native/ \
    -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-S default'"

    ## sedar<->native (native)
    "$start_script" \
    --dbms "$dbms"  \
    --input "$seeds_parent_dir"/input-set_for_squirrel/official_"$dbms" \
    $extraFlag \
    --rndname revision_repeat_squirrel_merge_sedarMixNative_native_initlib_"$rndname"_nodryrun_"$x" \
    --docker_params " \
    -e NO_AFL_SHUFFLE_QUEUE=1 \
    -e SQLSIM_AFLPP_NEW_COV_SEED_ONLY=1 \
    -e AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_$squirrelVersion.so \
    -e SQLSIM_AFLPP_DISABLE_DRY_RUN=1 \
    -e SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1 \
    -v $native_dir:/workspace/fuzzing/fuzz_out_dir/default/ \
    -v $sedar_dir:/workspace/fuzzing/fuzz_out_dir/sedar/ \
    -e SQLSIM_AFL_MASTER_SLAVE_SETTING='-S default'"

done
