#!/bin/bash

# translate testcases example.

exe_path=/root/jingzhou_workspace/dfuzz-griffin/docker/common/bld_griffin/extensions/transform_testcase
src_case_dir_path=/mnt/jingzhou_workspace/sqlsim/input-set/sqlite/
dst_case_dir_path=/root/jingzhou_workspace/dfuzz-griffin/docker/input-set/sqlite2sqlserver
dsn_name=sqlserver
case_pg_uri="postgres://postgres:mysecretpassword@172.17.0.1:5432/postgres?options=-c%20search_path%3Dsqlite"

mkdir -p "$dst_case_dir_path"

for x in "$src_case_dir_path"/*;
do
    case_path_basename="$(basename "$x")";
    "$exe_path" \
    --case_path="$x" \
    --dsn="$dsn_name" \
    --case_pg_uri="$case_pg_uri" \
    --output_case_path="$dst_case_dir_path"/"$case_path_basename" \
    --pg_uri ""
done