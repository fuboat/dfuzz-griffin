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

for ((x=1; x<=5; ++x))
do

"$start_script"  --dbms duckdb  --input "$seeds_parent_dir"/input-set_with_zero/postgres/     --rndname pgorigin_"$rndname"_"$x"
"$start_script"  --dbms duckdb  --input "$seeds_parent_dir"/input-set/openai_postgres2duckdb/  --rndname pg2duckdb_"$rndname"_"$x"

"$start_script"  --dbms duckdb  --input "$seeds_parent_dir"/input-set_with_zero/sqlite/       --rndname sqliteorigin_"$rndname"_"$x"
"$start_script"  --dbms duckdb  --input "$seeds_parent_dir"/input-set/openai_sqlite2duckdb/    --rndname sqlite2duckdb_"$rndname"_"$x"

"$start_script"  --dbms duckdb  --input "$seeds_parent_dir"/input-set_with_zero/mysql/       --rndname mysqlorigin_"$rndname"_"$x"
"$start_script"  --dbms duckdb  --input "$seeds_parent_dir"/input-set/openai_mysql2duckdb/    --rndname mysql2duckdb_"$rndname"_"$x"

done
