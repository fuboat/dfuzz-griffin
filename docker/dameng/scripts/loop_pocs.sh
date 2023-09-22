#!/bin/bash

v="$1"

if [[ -z "$v" ]]
then
    echo "Please set the mode base value as \$1."
    exit 1    
fi

for x in /dameng/griffin_dameng_ensemble_*/logSaved/*/griffin.log
do
    id=$(echo "$x" | sed "s/^.*id_0*\(.*\)_2023.*\$/\1/")
    if (( id % 30 != v ))
    then
        continue
    elif ! cat "$x" | /workspace/scripts/analysis_logs.sh | grep "JSON_KEYS" > /dev/null
    then
        echo "$x"; cat "$x" | /workspace/scripts/analysis_logs.sh | /workspace/scripts/testt
    fi 
done
