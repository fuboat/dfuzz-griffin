#!/bin/bash

SCRIPT_DIR=$(dirname -- "$( readlink -f -- "$0"; )")
cd "$SCRIPT_DIR"/ || exit 1

TARGET_DIR=../officials_to_griffin_compatible

mkdir -p "$TARGET_DIR"
cp ./official_duckdb/ "$TARGET_DIR" -r

sed "s/^\(statement\|query\|----\).*\$/;/" -i "$TARGET_DIR"/official_duckdb/*