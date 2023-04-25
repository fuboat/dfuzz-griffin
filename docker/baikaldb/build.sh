#!/bin/bash

SCRIPT_DIR=$(dirname -- "$( readlink -f -- "$0"; )")
cd "$SCRIPT_DIR"/ || exit 1

DOCKER_BUILDKIT=1 docker build $GRIFFIN_DOCKER_PARAMS --target=griffin_baikaldb -t griffin_baikaldb -f ./Dockerfile ./
