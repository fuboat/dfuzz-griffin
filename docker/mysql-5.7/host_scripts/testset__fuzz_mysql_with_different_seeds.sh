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
default_seeds="$SCRIPT_DIR"/../seeds
mysql5_7_42_seeds="$SCRIPT_DIR"/../seeds_5.7.42

for ((x=0; x<=29; ++x))
do

# "$start_script"  --dbms mysql57  --input "$seeds_parent_dir"/input-set_with_zero/mysql/     --rndname mysql8seed_"$rndname"_"$x"
# "$start_script"  --dbms mysql57  --input "$default_seeds"                                   --rndname mysql57seed_"$rndname"_"$x"
"$start_script"  --dbms mysql57  --input "$mysql5_7_42_seeds"                               --rndname mysql5742seed_"$rndname"_"$x"

done
