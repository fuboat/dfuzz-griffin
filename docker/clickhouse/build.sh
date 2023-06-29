#!/bin/bash

SCRIPT_DIR=$(dirname -- "$( readlink -f -- "$0"; )")
cd "$SCRIPT_DIR"/ || exit 1

DOCKER_BUILDKIT=1 docker build $GRIFFIN_DOCKER_PARAMS --target=griffin_clickhouse_base -t griffin_clickhouse_base -f ./build_binary.Dockerfile ./
DOCKER_BUILDKIT=1 docker build $GRIFFIN_DOCKER_PARAMS --target=griffin_clickhouse      -t griffin_clickhouse      -f ./build_binary.Dockerfile ./
