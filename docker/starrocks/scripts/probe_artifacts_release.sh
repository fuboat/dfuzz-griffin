#!/usr/bin/env bash

set -euo pipefail

# Diagnostic helper for artifact-style StarRocks images.
# This script directly probes release layouts in native/qemu modes and is not
# the validated Griffin standard fuzz path. The canonical fuzz verification
# entrypoint remains docker/starrocks/scripts/run_standard_qemu_fuzz_smoke.sh.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/../../.." && pwd)"

IMAGE_REPO="${IMAGE_REPO:-starrocks/artifacts-ubuntu}"
TAG="${TAG:-2.5.21}"
IMAGE="${IMAGE:-${IMAGE_REPO}:${TAG}}"
PROBE_TIMEOUT_SEC="${PROBE_TIMEOUT_SEC:-12}"
QEMU_BIN_ON_HOST="${QEMU_BIN_ON_HOST:-${REPO_ROOT}/docker/common/binaries/afl-qemu-trace}"
WORK_ROOT="${WORK_ROOT:-/tmp/starrocks_artifacts_probe_${TAG}}"

mkdir -p "${WORK_ROOT}"

if [[ ! -x "${QEMU_BIN_ON_HOST}" ]]; then
  echo "missing qemu binary: ${QEMU_BIN_ON_HOST}" >&2
  exit 1
fi

find_release_paths() {
  docker run --rm --platform linux/amd64 --entrypoint bash "${IMAGE}" -lc '
    set -euo pipefail
    be_bin="$(find /release -type f -name starrocks_be | head -n1 || true)"
    fe_start="$(find /release -type f -name start_fe.sh | head -n1 || true)"
    be_start="$(find /release -type f -name start_be.sh | head -n1 || true)"
    printf "be_bin=%s\nfe_start=%s\nbe_start=%s\n" "$be_bin" "$fe_start" "$be_start"
  '
}

run_mode() {
  local mode="$1"
  local log_file="$2"

  timeout "${PROBE_TIMEOUT_SEC}" docker run --rm --platform linux/amd64 \
    -v "${QEMU_BIN_ON_HOST}:/tmp/afl-qemu-trace:ro" \
    --entrypoint bash "${IMAGE}" -lc '
      set -euo pipefail
      be_bin="$(find /release -type f -name starrocks_be | head -n1 || true)"
      [[ -n "$be_bin" ]] || {
        echo "starrocks_be not found under /release" >&2
        exit 101
      }

      be_dir="$(dirname "$be_bin")"
      if [[ -z "${JAVA_HOME:-}" ]] && command -v java >/dev/null 2>&1; then
        JAVA_HOME="$(dirname "$(dirname "$(readlink -f "$(command -v java)")")")"
        export JAVA_HOME
      fi
      export LD_LIBRARY_PATH="$be_dir${JAVA_HOME:+:$JAVA_HOME/lib/server:$JAVA_HOME/lib}:${be_dir}/hadoop/native"

      if [[ "'"${mode}"'" == "native" ]]; then
        exec "$be_bin"
      else
        exec /tmp/afl-qemu-trace "$be_bin"
      fi
    ' >"${log_file}" 2>&1
}

classify_result() {
  local rc="$1"
  local log_file="$2"
  local verdict="unknown"
  local sigill="0"

  if grep -qiE "Illegal instruction|signal 4|SIGILL|uncaught target signal 4" "${log_file}"; then
    sigill="1"
  fi

  if [[ "${sigill}" == "1" ]]; then
    verdict="immediate_sigill"
  elif [[ "${rc}" == "124" ]]; then
    verdict="running_until_timeout"
  elif [[ "${rc}" == "0" ]]; then
    verdict="exited_cleanly_fast"
  else
    verdict="exited_nonzero_no_sigill"
  fi

  printf "rc=%s sigill=%s verdict=%s\n" "${rc}" "${sigill}" "${verdict}"
}

echo "image=${IMAGE}"
find_release_paths | tee "${WORK_ROOT}/paths.txt"

set +e
run_mode native "${WORK_ROOT}/native.log"
native_rc=$?
run_mode qemu "${WORK_ROOT}/qemu.log"
qemu_rc=$?
set -e

echo "native: $(classify_result "${native_rc}" "${WORK_ROOT}/native.log")"
echo "qemu:   $(classify_result "${qemu_rc}" "${WORK_ROOT}/qemu.log")"
echo "work_root=${WORK_ROOT}"
