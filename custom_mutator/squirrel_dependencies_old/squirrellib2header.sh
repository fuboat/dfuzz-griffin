#!/bin/bash

set -e
set -x

inputIrlibPath="$1"
outputHeaderPath="$2"

if [[ -z $inputIrlibPath || -z $outputHeaderPath ]]
then
    echo "set \$1 as input ir lib path, and \$2 as output header path."
    exit 1
fi

convertDirToOne() {
    local dirpath="$1"
    local tmpfile
    local tmpfilepath

    [[ -n $dirpath ]] || return 0
    
    tmpdir="$(mktemp -d)"

    tmpfile="$(basename "$dirpath")"
    tmpfilepath="$tmpdir"/"$tmpfile"

    for x in "$dirpath"/*
    do
        cat "$x" >> "$tmpfilepath"
    done

    (cd "$tmpdir"; xxd -i "$tmpfile") > "$outputHeaderPath"/"$tmpfile".h

    rm -rf "$tmpdir"
}

convertFileToOne() {
    local filepath="$1"

    [[ -n $filepath ]] || return 0

    (cd "$(dirname "$filepath")" ;xxd -i "$(basename "$filepath")") > "$outputHeaderPath"/"$(basename "$filepath")".h
}

mkdir -p "$outputHeaderPath"

initlibDir="$(find "$inputIrlibPath" -maxdepth 1 -name "*init_lib")"

convertDirToOne  "$initlibDir"
convertFileToOne "$(find "$inputIrlibPath" -maxdepth 1 -name "global_data*")"
convertFileToOne "$(find "$inputIrlibPath" -maxdepth 1 -name "pragma")"
convertFileToOne "$(find "$inputIrlibPath" -maxdepth 1 -name "safe_generate_type*")"
