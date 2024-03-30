#!/bin/bash

id=0

mkdir -p ./report

for x in ./pocs/*; do
    newname=$(printf "report/%03d_%s.sql" "$id" "$(basename "$x")");
    cp "$x" "$newname"
    ((++id))
done