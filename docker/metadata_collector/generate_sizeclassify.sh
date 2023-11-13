#!/bin/bash

SCRIPT_DIR=$(dirname -- "$(readlink -f -- "$0")")

mkdir -p "$SCRIPT_DIR"/input-set_sizeclassify
cd "$SCRIPT_DIR"/input-set_sizeclassify || exit 1

## get which test cases are used by these DBMS

fromDBMSs="mysql
sqlite
postgres"

toDBMSs="monetdb
virtuoso
duckdb
clickhouse"

for fromDBMS in $fromDBMSs; do

    d="$fromDBMS"

    mkdir -p "$d"/0_10
    mkdir -p "$d"/10_100
    mkdir -p "$d"/100_1000
    mkdir -p "$d"/1000_inf

    for x in ../input-set_with_zero/"$fromDBMS"/*; do
        stmtcount=$(../../../bld_griffin/extensions/count_zero_byte "$x")
        if (( stmtcount < 10 )); then
            cp "$x" "$d"/0_10/
        elif (( 10 <= stmtcount && stmtcount < 100 )); then
            cp "$x" "$d"/10_100/
        elif (( 100 <= stmtcount && stmtcount < 1000 )); then
            cp "$x" "$d"/100_1000/
        else
            cp "$x" "$d"/1000_inf/
        fi
    done
done

for fromDBMS in $fromDBMSs; do
    for toDBMS in $toDBMSs; do
        echo "from = $fromDBMS, to = $toDBMS"
        d=openai_"$fromDBMS"2"$toDBMS"/

        mkdir -p "$d"/0_10
        mkdir -p "$d"/10_100
        mkdir -p "$d"/100_1000
        mkdir -p "$d"/1000_inf

        for x in ../input-set/openai_"$fromDBMS"2"$toDBMS"/*; do
            stmtcount=$(../../../bld_griffin/extensions/count_zero_byte "$x")
            if (( stmtcount < 10 )); then
                cp "$x" "$d"/0_10/
            elif (( 10 <= stmtcount && stmtcount < 100 )); then
                cp "$x" "$d"/10_100/
            elif (( 100 <= stmtcount && stmtcount < 1000 )); then
                cp "$x" "$d"/100_1000/
            else
                cp "$x" "$d"/1000_inf/
            fi
        done
    done
done