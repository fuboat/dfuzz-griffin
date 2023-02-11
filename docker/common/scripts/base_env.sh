#!/bin/bash

[[ -n $GRIFFIN_CONTAINER ]] || (echo "the script should run in griffin docker container."; exit 1) || exit 1 

export GRIFFIN_AFLPP_PATH=/workspace/binaries/AFLplusplus_modified/
export GRIFFIN_LOG_PATH=/workspace/logs/griffin.log
export SQLSIM_TESTCASE_OUTPUT_PATH=$GRIFFIN_LOG_PATH

mkdir -p "$(dirname "$GRIFFIN_LOG_PATH")"
