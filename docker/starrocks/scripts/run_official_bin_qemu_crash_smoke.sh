#!/usr/bin/env bash

set -euo pipefail

# This script is intentionally diagnostic-oriented. It is useful for direct FE/BE
# startup probes, qemu smoke checks, afl-showmap checks, and crash-mode checks.
# It is not the validated standard Griffin fuzz path.
# For the reproducible standard path, use:
#   docker/starrocks/scripts/run_standard_qemu_fuzz_smoke.sh

CONTAINER_NAME="${CONTAINER_NAME:-griffin_starrocks_dbg_0406a}"
STARROCKS_HOME="${STARROCKS_HOME:-}"
AFL_BIN_ROOT="${AFL_BIN_ROOT:-/workspace/binaries}"
AFL_SRC="${AFL_SRC:-/workspace/binaries/AFLplusplus_modified}"
AFL_QEMU="${AFL_QEMU:-/workspace/binaries/afl-qemu-trace}"
JAVA_HOME_IN_CONTAINER="${JAVA_HOME_IN_CONTAINER:-/usr/lib/jvm/java-17-openjdk-amd64}"
FUZZ_SECONDS="${FUZZ_SECONDS:-20}"
PULL_TIMEOUT_SECONDS="${PULL_TIMEOUT_SECONDS:-120}"
SHOWMAP_TIMEOUT_MS="${SHOWMAP_TIMEOUT_MS:-5000}"
FUZZ_TIMEOUT_MS="${FUZZ_TIMEOUT_MS:-5000}"
HOST_PULL_LOG="${HOST_PULL_LOG:-/tmp/starrocks_pull.log}"
OFFICIAL_PULL_IMAGE="${OFFICIAL_PULL_IMAGE:-starrocks/be-ubuntu:2.5.21}"

de() {
  docker exec "${CONTAINER_NAME}" bash -lc "$1"
}

de_nonstrict() {
  if ! docker exec "${CONTAINER_NAME}" bash -lc "$1"; then
    return 0
  fi
}

log() {
  printf '[starrocks-diagnostic-smoke] %s\n' "$*"
}

require_cmd() {
  command -v "$1" >/dev/null 2>&1 || {
    echo "missing command: $1" >&2
    exit 1
  }
}

ensure_container_ready() {
  docker ps --format '{{.Names}}' | grep -qx "${CONTAINER_NAME}" || {
    echo "container not running: ${CONTAINER_NAME}" >&2
    exit 1
  }
}

resolve_starrocks_home() {
  if [[ -n "${STARROCKS_HOME}" ]]; then
    log "using STARROCKS_HOME override: ${STARROCKS_HOME}"
    return 0
  fi

  STARROCKS_HOME="$(docker exec "${CONTAINER_NAME}" bash -lc "export GRIFFIN_CONTAINER=1; source /workspace/scripts/env.sh >/tmp/sr_env_resolve.log 2>&1; printf '%s' \"\${STARROCKS_PACKAGE_HOME}\"")" || {
    echo "failed to resolve STARROCKS_HOME via /workspace/scripts/env.sh in ${CONTAINER_NAME}" >&2
    de_nonstrict "tail -n 120 /tmp/sr_env_resolve.log || true"
    exit 1
  }

  [[ -n "${STARROCKS_HOME}" ]] || {
    echo "resolved STARROCKS_HOME is empty" >&2
    exit 1
  }
  log "resolved STARROCKS_HOME=${STARROCKS_HOME}"
}

probe_official_image_pull() {
  log "probe official image pull: ${OFFICIAL_PULL_IMAGE}"
  if timeout "${PULL_TIMEOUT_SECONDS}" docker pull --platform linux/amd64 "${OFFICIAL_PULL_IMAGE}" \
    >"${HOST_PULL_LOG}" 2>&1; then
    log "official image pull succeeded"
    return 0
  fi
  log "official image pull did not finish, keep host log: ${HOST_PULL_LOG}"
  tail -n 40 "${HOST_PULL_LOG}" || true
  return 1
}

check_official_binary_presence() {
  log "check official binary tree in container (STARROCKS_HOME=${STARROCKS_HOME})"
  de "test -x '${STARROCKS_HOME}/fe/bin/start_fe.sh'"
  de "test -x '${STARROCKS_HOME}/be/bin/start_be.sh'"
  de "test -x '${STARROCKS_HOME}/be/lib/starrocks_be'"
}

start_fe_and_verify() {
  log "start FE (normal mode)"
  de_nonstrict "'${STARROCKS_HOME}/fe/bin/stop_fe.sh' >/tmp/sr_stop_fe.log 2>&1 || true"
  de "JAVA_HOME='${JAVA_HOME_IN_CONTAINER}' '${STARROCKS_HOME}/fe/bin/start_fe.sh' --daemon"
  de "sleep 8"
  de "pgrep -fa 'StarRocksFE|com.starrocks' | sed -n '1,20p'"
  de "echo FE_PORT_8030=\$( (timeout 2 bash -lc '</dev/tcp/127.0.0.1/8030' >/dev/null 2>&1 && echo 1) || echo 0 )"
  de "echo FE_PORT_9030=\$( (timeout 2 bash -lc '</dev/tcp/127.0.0.1/9030' >/dev/null 2>&1 && echo 1) || echo 0 )"
  de "grep -n 'FE started successfully\\|Open mysql server success\\|HttpServer/HttpsServer started' '${STARROCKS_HOME}/fe/log/fe.log' | tail -n 6 || true"
}

start_be_normal_and_verify() {
  log "start BE (normal mode)"
  de_nonstrict "'${STARROCKS_HOME}/be/bin/stop_be.sh' >/tmp/sr_stop_be.log 2>&1 || true"
  de_nonstrict "pkill -f starrocks_be >/dev/null 2>&1 || true"
  de_nonstrict "JAVA_HOME='${JAVA_HOME_IN_CONTAINER}' '${STARROCKS_HOME}/be/bin/start_be.sh' --daemon || true"
  de "sleep 5"
  de "pgrep -fa '^.*starrocks_be.*$' | sed -n '1,20p' || true"
  de "echo BE_PORT_8040=\$( (timeout 2 bash -lc '</dev/tcp/127.0.0.1/8040' >/dev/null 2>&1 && echo 1) || echo 0 )"
  de "echo BE_PORT_9050=\$( (timeout 2 bash -lc '</dev/tcp/127.0.0.1/9050' >/dev/null 2>&1 && echo 1) || echo 0 )"
  de "echo BE_PORT_9060=\$( (timeout 2 bash -lc '</dev/tcp/127.0.0.1/9060' >/dev/null 2>&1 && echo 1) || echo 0 )"
  de "sed -n '1,80p' '${STARROCKS_HOME}/be/log/be.out' || true"
}

ensure_afl_toolchain() {
  log "ensure qemu + afl toolchain in container"
  de "test -x '${AFL_QEMU}'"
  de "test -x '${AFL_SRC}/afl-fuzz' && test -x '${AFL_SRC}/afl-showmap' || (cd '${AFL_SRC}' && make -j8 afl-fuzz afl-showmap)"
  de "ln -sf '${AFL_QEMU}' /usr/bin/afl-qemu-trace"
}

run_qemu_direct_probe() {
  log "run direct afl-qemu-trace probe on starrocks_be"
  de "cd '${STARROCKS_HOME}/be'; \
      export JAVA_HOME='${JAVA_HOME_IN_CONTAINER}'; \
      export LD_LIBRARY_PATH=\"\$PWD/lib:\$JAVA_HOME/lib/server:\$JAVA_HOME/lib:\$PWD/lib/hadoop/native\"; \
      timeout 20 '${AFL_QEMU}' ./lib/starrocks_be >/tmp/sr_be_qemu_direct.out 2>&1; \
      rc=\$?; echo QEMU_DIRECT_RC=\$rc; sed -n '1,120p' /tmp/sr_be_qemu_direct.out"
}

run_showmap_probe() {
  log "run afl-showmap -Q probe"
  de "cd '${STARROCKS_HOME}/be'; \
      export JAVA_HOME='${JAVA_HOME_IN_CONTAINER}'; \
      export LD_LIBRARY_PATH=\"\$PWD/lib:\$JAVA_HOME/lib/server:\$JAVA_HOME/lib:\$PWD/lib/hadoop/native\"; \
      export AFL_PATH='${AFL_BIN_ROOT}'; \
      rm -f /tmp/sr_be_showmap.map /tmp/sr_be_showmap.log; \
      '${AFL_SRC}/afl-showmap' -Q -m none -t '${SHOWMAP_TIMEOUT_MS}' -o /tmp/sr_be_showmap.map -- ./lib/starrocks_be </dev/null >/tmp/sr_be_showmap.log 2>&1; \
      rc=\$?; echo SHOWMAP_RC=\$rc; \
      ls -lah /tmp/sr_be_showmap.map /tmp/sr_be_showmap.log; \
      sed -n '1,160p' /tmp/sr_be_showmap.log; \
      sed -n '1,40p' /tmp/sr_be_showmap.map"
}

rebuild_afl_for_2m_map_if_needed() {
  local map_msg
  map_msg="$(de "grep -n 'coverage map size of 2097152 is larger than the one this afl++ is set with (1048576)' /tmp/sr_afl_fuzz.log 2>/dev/null || true")"
  if [[ -z "${map_msg}" ]]; then
    return 0
  fi
  log "detect map-size mismatch, rebuild afl-fuzz/afl-showmap with MAP_SIZE_POW2=21"
  de "cd '${AFL_SRC}'; \
      sed -i 's/^#define MAP_SIZE_POW2 20$/#define MAP_SIZE_POW2 21/' include/config.h; \
      make clean >/tmp/sr_afl_make_clean.log 2>&1 || true; \
      make -j8 afl-fuzz afl-showmap"
}

run_afl_crash_mode_smoke() {
  log "run afl-fuzz -Q -C crash-mode smoke for ${FUZZ_SECONDS}s"
  de "cd '${STARROCKS_HOME}/be'; \
      export JAVA_HOME='${JAVA_HOME_IN_CONTAINER}'; \
      export LD_LIBRARY_PATH=\"\$PWD/lib:\$JAVA_HOME/lib/server:\$JAVA_HOME/lib:\$PWD/lib/hadoop/native\"; \
      export AFL_PATH='${AFL_BIN_ROOT}'; \
      export AFL_NO_UI=1; \
      export AFL_SKIP_CPUFREQ=1; \
      export AFL_NO_AFFINITY=1; \
      export AFL_I_DONT_CARE_ABOUT_MISSING_CRASHES=1; \
      mkdir -p /tmp/sr_afl_in; \
      printf 'seed\n' >/tmp/sr_afl_in/seed0; \
      rm -rf /tmp/sr_afl_out_be_qemuC; \
      timeout $((FUZZ_SECONDS + 70)) '${AFL_SRC}/afl-fuzz' -Q -C -m none -t '${FUZZ_TIMEOUT_MS}' -i /tmp/sr_afl_in -o /tmp/sr_afl_out_be_qemuC -V '${FUZZ_SECONDS}' -- ./lib/starrocks_be </dev/null >/tmp/sr_afl_fuzz.log 2>&1; \
      rc=\$?; echo AFL_FUZZ_RC=\$rc; \
      sed -n '1,260p' /tmp/sr_afl_fuzz.log; \
      echo '--- fuzzer_stats ---'; \
      sed -n '1,260p' /tmp/sr_afl_out_be_qemuC/default/fuzzer_stats 2>/dev/null || true; \
      echo '--- plot_data (tail) ---'; \
      tail -n 10 /tmp/sr_afl_out_be_qemuC/default/plot_data 2>/dev/null || true"

  rebuild_afl_for_2m_map_if_needed

  if de "grep -q 'coverage map size of 2097152 is larger than the one this afl++ is set with (1048576)' /tmp/sr_afl_fuzz.log 2>/dev/null"; then
    log "rerun crash-mode smoke after rebuild"
    de "cd '${STARROCKS_HOME}/be'; \
        export JAVA_HOME='${JAVA_HOME_IN_CONTAINER}'; \
        export LD_LIBRARY_PATH=\"\$PWD/lib:\$JAVA_HOME/lib/server:\$JAVA_HOME/lib:\$PWD/lib/hadoop/native\"; \
        export AFL_PATH='${AFL_BIN_ROOT}'; \
        export AFL_NO_UI=1; \
        export AFL_SKIP_CPUFREQ=1; \
        export AFL_NO_AFFINITY=1; \
        export AFL_I_DONT_CARE_ABOUT_MISSING_CRASHES=1; \
        mkdir -p /tmp/sr_afl_in; \
        printf 'seed\n' >/tmp/sr_afl_in/seed0; \
        rm -rf /tmp/sr_afl_out_be_qemuC; \
        timeout $((FUZZ_SECONDS + 70)) '${AFL_SRC}/afl-fuzz' -Q -C -m none -t '${FUZZ_TIMEOUT_MS}' -i /tmp/sr_afl_in -o /tmp/sr_afl_out_be_qemuC -V '${FUZZ_SECONDS}' -- ./lib/starrocks_be </dev/null >/tmp/sr_afl_fuzz.log 2>&1; \
        rc=\$?; echo AFL_FUZZ_RC=\$rc; \
        sed -n '1,260p' /tmp/sr_afl_fuzz.log; \
        echo '--- fuzzer_stats ---'; \
        sed -n '1,260p' /tmp/sr_afl_out_be_qemuC/default/fuzzer_stats 2>/dev/null || true; \
        echo '--- plot_data (tail) ---'; \
        tail -n 10 /tmp/sr_afl_out_be_qemuC/default/plot_data 2>/dev/null || true"
  fi
}

main() {
  require_cmd docker
  printf 'target_mode        : %s\n' "diagnostic_crash_qemu_probe"
  log "diagnostic-only path: this script does not represent the validated standard start_all.sh fuzz workflow"
  ensure_container_ready
  resolve_starrocks_home

  probe_official_image_pull || true
  check_official_binary_presence
  start_fe_and_verify
  start_be_normal_and_verify
  ensure_afl_toolchain
  run_qemu_direct_probe
  run_showmap_probe
  run_afl_crash_mode_smoke
  log "done"
}

main "$@"
