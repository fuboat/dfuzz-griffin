#!/bin/bash

id=0
for x in $(ls pocs -v); do
    cat pocs/"$x" | sed '\A^.*\(/\*\|force_exit_all\|\*/\).*Ad' | sed 's/\(--\|#\).*$//' | tr '\n' ' ' | tr '\0' '\n' | sed '\A^.*\(/\*\|force_exit_all\|\*/\).*Ad' | sed 's/\([^;[:space:]]\)[[:space:]]*$/\1;/' > report/"$(printf "%03d" $id)"_"$x".sql;
    { echo ""; echo "/*"; cat pocs/"$x" | grep "force_exit_all" --binary-files=text; echo "*/"; } >> report/"$(printf "%03d" $id)"_"$x".sql;
    ((++id)); 
done
