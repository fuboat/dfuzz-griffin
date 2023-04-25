#!/bin/bash

SCRIPT_DIR=$(dirname -- "$( readlink -f -- "$0"; )")
cd "$SCRIPT_DIR"/ || exit 1

cd .. || exit 1

set -e
set -x

git submodule init
git submodule update
./docker/common/build_base_image.sh
DOCKER_BUILDKIT=1 docker build $GRIFFIN_DOCKER_PARAMS --target=griffin_build -t griffin_build -f ./docker/Dockerfile ./
cd ./docker/common/
docker run --rm griffin_build tar -c -C /workspace/ bld_griffin         | tar x
docker run --rm griffin_build tar -c -C /workspace/ bld_griffin_dynamic | tar x
./build_base_image.sh
