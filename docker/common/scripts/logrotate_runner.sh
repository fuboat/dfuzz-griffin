#!/bin/bash

[[ -n $GRIFFIN_CONTAINER ]] || (echo "the script should run in griffin docker container."; exit 1) || exit 1 

apt -y install logrotate

while true
do
chown root /workspace/configs/logrotate.conf
logrotate  /workspace/configs/logrotate.conf
done
