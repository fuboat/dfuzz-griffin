#!/bin/bash

set -e
set -x

git submodule init
git submodule update
./docker/common/build_base_image.sh
DOCKER_BUILDKIT=1 docker build $GRIFFIN_DOCKER_PARAMS --target=griffin_build -t griffin_build -f ./Dockerfile ./
cd ./docker/common/
docker run --rm griffin_build tar -c -C /workspace/ bld_griffin | tar x
