#!/bin/bash

originDir="$1"
targetDir="$2"

if [[ ! -d "$originDir" ]]
then
    echo "Error: originDir($originDir) is not a directory."
    exit 1
fi

originDir="$(realpath "$originDir")"
targetDir="$(realpath "$targetDir")"

SCRIPT_DIR=$(dirname -- "$( readlink -f -- "$0"; )")
cd "$SCRIPT_DIR"/ || exit 1

mkdir -p "$targetDir"

for x in "$originDir"/*
do
    ../common/bld_griffin/extensions/split_case_into_squirrel_style "$x" "$targetDir" "$(basename "$x")"
done
