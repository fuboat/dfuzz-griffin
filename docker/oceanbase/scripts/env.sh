#!/bin/bash

[[ -n $GRIFFIN_CONTAINER ]] || { echo "the script should run in griffin docker container."; exit 1; }

export LEGO_MAP_SIZE_DEFAULT_VALUE=1200000
