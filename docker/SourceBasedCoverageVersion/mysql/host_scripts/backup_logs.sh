#!/bin/bash

for x in $(docker ps -a --format "{{.Names}}" | grep griffin_mysql_)
do
    mkdir "$x"
    docker cp "$x":/workspace/logSaved ./"$x"/
    docker cp "$x":/workspace/fuzzerStatLogging ./"$x"/
done