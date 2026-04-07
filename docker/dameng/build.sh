#!/bin/bash

SCRIPT_DIR=$(dirname -- "$( readlink -f -- "$0"; )")
cd "$SCRIPT_DIR"/ || exit 1

mkdir -p seeds

cp -r ../metadata_collector/input-set/openai_mysql2dameng/*    ./seeds/
cp -r ../metadata_collector/input-set/openai_sqlite2dameng/*   ./seeds/
cp -r ../metadata_collector/input-set/openai_postgres2dameng/* ./seeds/

DOCKER_BUILDKIT=1 docker build $GRIFFIN_DOCKER_PARAMS \
    --target=griffin_dameng \
    -t griffin_dameng \
    -f ./Dockerfile ./
