#!/bin/bash

[[ -n $GRIFFIN_CONTAINER ]] || (echo "the script should run in griffin docker container."; exit 1) || exit 1 

chown root /workspace/configs/logrotate.conf
chmod 600  /workspace/configs/logrotate.conf

while true
do
logrotate  /workspace/configs/logrotate.conf
sleep 5
done
