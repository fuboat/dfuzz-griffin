#!/bin/bash

originDir="$1"
middleDir="$2"
targetDir="$3"

if [[ -z "$originDir" || -z "$middleDir" || -z "$targetDir" ]]
then
    echo "Set \$1, \$2, \$3 as originalDir, middleDir, and targetDir, respectively."
    exit 1
fi

if [[ ! -d "$originDir" ]]
then
    echo "Error: originDir($originDir) is not a directory."
    exit 1
fi

originDir="$(realpath "$originDir")"
middleDir="$(realpath "$middleDir")"
targetDir="$(realpath "$targetDir")"

SCRIPT_DIR=$(dirname -- "$( readlink -f -- "$0"; )")
cd "$SCRIPT_DIR"/ || exit 1

mkdir -p "$middleDir"

for x in "$originDir"/*
do
    ../common/bld_griffin/extensions/split_case_into_squirrel_style "$x" "$middleDir" "$(basename "$x")"
done

mkdir -p "$targetDir"

if grep "mysql" <<< "$(basename "$originDir")"
then
    ../common/bld_griffin/custom_mutator/squirrel_dependencies/tester_mysql    squirrel_validate "$middleDir" "$targetDir"
elif grep "postgres" <<< "$(basename "$originDir")"
then
    ../common/bld_griffin/custom_mutator/squirrel_dependencies/tester_postgres squirrel_validate "$middleDir" "$targetDir"
else
    ../common/bld_griffin/custom_mutator/squirrel_dependencies/tester_sqlite   squirrel_validate "$middleDir" "$targetDir"
fi

