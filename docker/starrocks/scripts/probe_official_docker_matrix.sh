#!/usr/bin/env bash

set -euo pipefail

# Diagnostic matrix probe.
# This script is for tag/repo screening only. It directly probes official images
# in native and qemu modes and is not the validated standard Griffin fuzz path.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/../../.." && pwd)"

IMAGE_REPO="${IMAGE_REPO:-starrocks/allin1-ubuntu}"
PROBE_TIMEOUT_SEC="${PROBE_TIMEOUT_SEC:-12}"
PULL_TIMEOUT_SEC="${PULL_TIMEOUT_SEC:-1800}"
QEMU_BIN_ON_HOST="${QEMU_BIN_ON_HOST:-${REPO_ROOT}/docker/common/binaries/afl-qemu-trace}"
OUTPUT_TSV="${OUTPUT_TSV:-/tmp/starrocks_official_matrix_$(date +%Y%m%d_%H%M%S).tsv}"
WORK_LOG_ROOT="${WORK_LOG_ROOT:-/tmp/starrocks_official_matrix_logs}"
SKIP_PROBE="${SKIP_PROBE:-0}"

if [[ $# -gt 0 ]]; then
  TAGS=("$@")
else
  TAGS=(
    "2.5.4"
    "2.5.5"
    "2.5.6"
    "2.5.7"
    "2.5.8"
    "2.5.9"
    "2.5.10"
    "2.5.11"
    "2.5.12"
    "2.5.13"
    "2.5.14"
    "2.5.15"
    "2.5.16"
    "2.5.17"
    "2.5.18"
    "2.5.19"
    "2.5.20"
    "2.5.21"
    "3.1.0"
    "3.1.1"
    "3.1.2"
    "3.1.3"
    "3.1.4"
    "3.1.5"
    "3.1.6"
    "3.1.7"
    "3.1.8"
    "3.1.9"
    "3.1.10"
    "3.1.11"
    "3.1.12"
    "3.1.13"
    "3.1.14"
    "3.1.15"
    "3.1.16"
    "3.1.17"
    "2.5-latest"
  )
fi

mkdir -p "${WORK_LOG_ROOT}"

if [[ ! -x "${QEMU_BIN_ON_HOST}" ]]; then
  echo "qemu binary is missing or not executable: ${QEMU_BIN_ON_HOST}" >&2
  exit 1
fi

run_probe_in_container() {
  local image="$1"
  local mode="$2"   # native | qemu
  local log_file="$3"
  local rc_file="$4"
  local docker_args=()

  if [[ "${mode}" == "qemu" ]]; then
    docker_args+=(
      -v "${QEMU_BIN_ON_HOST}:/tmp/afl-qemu-trace:ro"
    )
  fi

  set +e
  timeout "${PROBE_TIMEOUT_SEC}" docker run --rm --platform linux/amd64 \
    "${docker_args[@]}" \
    --entrypoint bash "${image}" -lc '
      set -euo pipefail
      cd /opt/starrocks/be
      if [[ -z "${JAVA_HOME:-}" ]]; then
        if command -v java >/dev/null 2>&1; then
          JAVA_HOME="$(dirname "$(dirname "$(readlink -f "$(command -v java)")")")"
          export JAVA_HOME
        fi
      fi
      export LD_LIBRARY_PATH="$PWD/lib${JAVA_HOME:+:$JAVA_HOME/lib/server:$JAVA_HOME/lib}:$PWD/lib/hadoop/native"
      if [[ "'"${mode}"'" == "native" ]]; then
        exec ./lib/starrocks_be
      else
        exec /tmp/afl-qemu-trace ./lib/starrocks_be
      fi
    ' >"${log_file}" 2>&1
  local probe_rc=$?
  set -e

  printf "%s" "${probe_rc}" > "${rc_file}"
}

extract_status() {
  local rc="$1"
  local log_file="$2"
  local mode="$3"

  local sigill=0
  if grep -qiE "Illegal instruction|signal 4|SIGILL|uncaught target signal 4" "${log_file}"; then
    sigill=1
  fi

  local running=0
  if [[ "${rc}" == "124" ]]; then
    running=1
  fi

  local verdict="unknown"
  if [[ "${sigill}" == "1" ]]; then
    verdict="immediate_sigill"
  elif [[ "${running}" == "1" ]]; then
    verdict="running_until_timeout"
  elif [[ "${rc}" == "0" ]]; then
    verdict="exited_cleanly_fast"
  else
    verdict="exited_nonzero_no_sigill"
  fi

  printf "%s\t%s\t%s\t%s" "${rc}" "${sigill}" "${running}" "${verdict}"
}

echo -e "tag\timage\tpull_ok\tnative_rc\tnative_sigill\tnative_running\tnative_verdict\tqemu_rc\tqemu_sigill\tqemu_running\tqemu_verdict\tlog_dir" > "${OUTPUT_TSV}"

for tag in "${TAGS[@]}"; do
  image="${IMAGE_REPO}:${tag}"
  tag_safe="${tag//[^a-zA-Z0-9._-]/_}"
  log_dir="${WORK_LOG_ROOT}/${tag_safe}"
  mkdir -p "${log_dir}"

  echo "[matrix] tag=${tag} image=${image}"
  pull_ok=1
  if docker image inspect "${image}" >/dev/null 2>&1; then
    echo "[matrix] image already local: ${image}" | tee -a "${log_dir}/pull.log"
  else
    echo "[matrix] pulling ${image} (timeout=${PULL_TIMEOUT_SEC}s)" | tee -a "${log_dir}/pull.log"
    set +e
    timeout "${PULL_TIMEOUT_SEC}" docker pull --platform linux/amd64 "${image}" >>"${log_dir}/pull.log" 2>&1
    pull_rc=$?
    set -e
    if [[ "${pull_rc}" != "0" ]]; then
      pull_ok=0
      echo "[matrix] pull failed for ${image}, rc=${pull_rc}"
      echo -e "${tag}\t${image}\t0\tNA\tNA\tNA\tpull_failed\tNA\tNA\tNA\tpull_failed\t${log_dir}" >> "${OUTPUT_TSV}"
      continue
    fi
  fi

  if [[ "${SKIP_PROBE}" == "1" ]]; then
    echo "[matrix] SKIP_PROBE=1, record pull-only result for ${image}"
    echo -e "${tag}\t${image}\t${pull_ok}\tNA\tNA\tNA\tprobe_skipped\tNA\tNA\tNA\tprobe_skipped\t${log_dir}" >> "${OUTPUT_TSV}"
    continue
  fi

  run_probe_in_container "${image}" "native" "${log_dir}/native.log" "${log_dir}/native.rc"
  native_rc="$(cat "${log_dir}/native.rc")"
  native_status="$(extract_status "${native_rc}" "${log_dir}/native.log" "native")"

  run_probe_in_container "${image}" "qemu" "${log_dir}/qemu.log" "${log_dir}/qemu.rc"
  qemu_rc="$(cat "${log_dir}/qemu.rc")"
  qemu_status="$(extract_status "${qemu_rc}" "${log_dir}/qemu.log" "qemu")"

  echo -e "${tag}\t${image}\t${pull_ok}\t${native_status}\t${qemu_status}\t${log_dir}" >> "${OUTPUT_TSV}"
  echo "[matrix] done tag=${tag} native_rc=${native_rc} qemu_rc=${qemu_rc}"
done

echo "matrix_result_tsv=${OUTPUT_TSV}"
