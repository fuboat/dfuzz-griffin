#!/usr/bin/env bash

set -euo pipefail

# Diagnostic helper around probe_official_docker_matrix.sh.
# Use this only when screening for non-AVX / non-AVX2-compatible official tags.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

PROBE_TIMEOUT_SEC="${PROBE_TIMEOUT_SEC:-12}"
PULL_TIMEOUT_SEC="${PULL_TIMEOUT_SEC:-1800}"

COMMON_TAGS=(
  2.5.4
  2.5.5
  2.5.6
  2.5.7
  2.5.8
  2.5.9
  2.5.10
  2.5.11
  2.5.12
  2.5.13
  2.5.14
  2.5.15
  2.5.16
  2.5.17
  2.5.18
  2.5.19
  2.5.20
  2.5.21
  3.1.0
  3.1.1
  3.1.2
  3.1.3
  3.1.4
  3.1.5
  3.1.6
  3.1.7
  3.1.8
  3.1.9
  3.1.10
  3.1.11
  3.1.12
  3.1.13
  3.1.14
  3.1.15
  3.1.16
  3.1.17
)

run_repo() {
  local repo="$1"
  echo "[non-avx] probing repo=${repo}"
  IMAGE_REPO="${repo}" \
  PROBE_TIMEOUT_SEC="${PROBE_TIMEOUT_SEC}" \
  PULL_TIMEOUT_SEC="${PULL_TIMEOUT_SEC}" \
  bash "${SCRIPT_DIR}/probe_official_docker_matrix.sh" "${COMMON_TAGS[@]}"
}

run_repo "starrocks/be-ubuntu"
run_repo "starrocks/allin1-ubuntu"
