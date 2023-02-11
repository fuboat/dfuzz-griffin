#!/bin/bash

SCRIPT_DIR=$(dirname -- "$( readlink -f -- "$0"; )")
cd "$SCRIPT_DIR"/ || exit 1

DOCKER_BUILDKIT=1 docker build $GRIFFIN_DOCKER_PARAMS --target=griffin_base    -t griffin_base    -f ./base.Dockerfile ./
DOCKER_BUILDKIT=1 docker build $GRIFFIN_DOCKER_PARAMS --target=griffin_base_ex -t griffin_base_ex -f ./base.Dockerfile ./
