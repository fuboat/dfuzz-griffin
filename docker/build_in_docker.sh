#!/bin/bash

SCRIPT_DIR=$(dirname -- "$( readlink -f -- "$0"; )")
cd "$SCRIPT_DIR"/ || exit 1

cd .. || exit 1

set -e
set -x

git submodule init
git submodule update
(cd custom_mutator/squirrel_dependencies/squirrel_original/squirrel/; git submodule init; git submodule update;)
./docker/common/build_base_image.sh || true
DOCKER_BUILDKIT=1 docker build $GRIFFIN_DOCKER_PARAMS --target=griffin_build -t griffin_build -f ./docker/Dockerfile ./
cd ./docker/common/
# docker run --rm griffin_build tar -c -C /workspace/ bld_griffin         | tar x
# docker run --rm griffin_build tar -c -C /workspace/ bld_griffin_dynamic | tar x
docker run --name griffin_build_tmp -itd griffin_build bash
docker cp griffin_build_tmp:/workspace/bld_griffin         ./
docker cp griffin_build_tmp:/workspace/bld_griffin_dynamic ./
docker container rm griffin_build_tmp -f
./build_base_image.sh
