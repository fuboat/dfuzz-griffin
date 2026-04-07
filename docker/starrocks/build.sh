#!/bin/bash

set -euo pipefail

# Build the final reproducible griffin_starrocks image used by the validated
# standard Griffin path: /workspace/scripts/start_all.sh + BE under qemu.

SCRIPT_DIR=$(dirname -- "$(readlink -f -- "$0")")
REPO_ROOT=$(readlink -f -- "$SCRIPT_DIR/../..")
STARROCKS_VERSION="${STARROCKS_VERSION:-2.5.21}"
STARROCKS_FE_IMAGE="${STARROCKS_FE_IMAGE:-starrocks/fe-ubuntu:${STARROCKS_VERSION}}"
STARROCKS_BE_IMAGE="${STARROCKS_BE_IMAGE:-starrocks/be-ubuntu:${STARROCKS_VERSION}}"
STARROCKS_VERSION_HOME="${STARROCKS_VERSION_HOME:-StarRocks-${STARROCKS_VERSION}-ubuntu-amd64}"
STARROCKS_OVERLAY_DIR="${STARROCKS_OVERLAY_DIR:-$SCRIPT_DIR/overlay}"

if [[ -f "${STARROCKS_OVERLAY_DIR}/starrocks_be" || -d "${STARROCKS_OVERLAY_DIR}/be" ]]; then
  echo "Using local StarRocks BE overlay from ${STARROCKS_OVERLAY_DIR}"
else
  echo "Building with official StarRocks FE/BE images only (no local overlay found at ${STARROCKS_OVERLAY_DIR})"
fi

DOCKER_BUILDKIT=1 docker build ${GRIFFIN_DOCKER_PARAMS:-} \
  --target=griffin_starrocks \
  -t griffin_starrocks \
  --build-context starrocks_overlay_ctx="${STARROCKS_OVERLAY_DIR}" \
  --build-arg STARROCKS_FE_IMAGE="${STARROCKS_FE_IMAGE}" \
  --build-arg STARROCKS_BE_IMAGE="${STARROCKS_BE_IMAGE}" \
  --build-arg STARROCKS_VERSION_HOME="${STARROCKS_VERSION_HOME}" \
  -f "$SCRIPT_DIR/Dockerfile" \
  "$REPO_ROOT"
