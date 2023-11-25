#!/bin/bash

SCRIPT_DIR=$(dirname -- "$(readlink -f -- "$0")")

mkdir -p "$SCRIPT_DIR"/input-set_oneone
cd "$SCRIPT_DIR"/input-set_oneone || exit 1

## get which test cases are used by these DBMS

fromDBMSs="mysql
sqlite
postgres"

toDBMSs="monetdb
virtuoso
duckdb
clickhouse"

for fromDBMS in $fromDBMSs; do
    mkdir "$fromDBMS"_zero

    for x in ../input-set_with_zero/"$fromDBMS"/*; do
        ../../../bld_griffin/extensions/split_case_into_oneone "$x" "$fromDBMS"_zero
    done
done


for fromDBMS in $fromDBMSs; do
    for toDBMS in $toDBMSs; do

        echo "from = $fromDBMS, to = $toDBMS"

        echo "calculating transferred..."
        mkdir -p openai_"$fromDBMS"2"$toDBMS"
        
        for f in ../input-set/openai_"$fromDBMS"2"$toDBMS"/*; do
            ../../../bld_griffin/extensions/split_case_into_oneone "$f" openai_"$fromDBMS"2"$toDBMS"
        done


        echo "calculating used..."
        mkdir -p used_"$fromDBMS"2"$toDBMS"

        for f in ../input-set/openai_"$fromDBMS"2"$toDBMS"/*; do
            prefix=./"$fromDBMS"_zero/"$(basename "$f")".oneone

            filelist=()

            for ((i=0;;++i)); do
                test -e "$prefix.$i" || break
                filelist+=("$prefix.$i")

                if (( i % 1000 == 0 )); then
                    cp "${filelist[@]}" used_"$fromDBMS"2"$toDBMS"
                    filelist=()
                fi
            done

            echo "$f"
            cp "${filelist[@]}" used_"$fromDBMS"2"$toDBMS"
        done
    done
done
