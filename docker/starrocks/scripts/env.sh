#!/bin/bash

set -euo pipefail

[[ -n "${GRIFFIN_CONTAINER:-}" ]] || {
  echo "the script should run in griffin docker container."
  exit 1
}

mkdir -p /workspace/starrocks

is_valid_starrocks_home() {
  local candidate="$1"
  [[ -d "${candidate}" ]] &&
  [[ -x "${candidate}/fe/bin/start_fe.sh" ]] &&
  [[ -x "${candidate}/be/lib/starrocks_be" ]]
}

select_valid_starrocks_home() {
  local candidate
  local -a valid_candidates=()

  shopt -s nullglob
  for candidate in /workspace/starrocks/StarRocks-*; do
    if is_valid_starrocks_home "${candidate}"; then
      valid_candidates+=("${candidate}")
    fi
  done
  shopt -u nullglob

  if ((${#valid_candidates[@]} == 0)); then
    return 1
  fi

  printf '%s\n' "${valid_candidates[@]}" | sort -V | tail -n 1
}

ensure_current_starrocks_home() {
  local current_link="/workspace/starrocks/current"
  local current_target=""
  local selected_target=""

  if [[ -e "${current_link}" || -L "${current_link}" ]]; then
    current_target="$(readlink -f "${current_link}" 2>/dev/null || true)"
    if is_valid_starrocks_home "${current_target}"; then
      return 0
    fi
  fi

  selected_target="$(select_valid_starrocks_home || true)"
  if [[ -z "${selected_target}" ]]; then
    echo "no valid StarRocks package found under /workspace/starrocks (need fe/bin/start_fe.sh and be/lib/starrocks_be)." >&2
    return 1
  fi

  if [[ -e "${current_link}" && ! -L "${current_link}" ]]; then
    mv "${current_link}" "${current_link}.invalid.$(date +%s)"
  fi
  ln -sfn "${selected_target}" "${current_link}"
}

ensure_current_starrocks_home

export STARROCKS_PACKAGE_HOME="${STARROCKS_PACKAGE_HOME:-/workspace/starrocks/current}"
if ! is_valid_starrocks_home "${STARROCKS_PACKAGE_HOME}"; then
  echo "STARROCKS_PACKAGE_HOME is invalid: ${STARROCKS_PACKAGE_HOME}" >&2
  exit 1
fi
export STARROCKS_FE_HOME="${STARROCKS_FE_HOME:-${STARROCKS_PACKAGE_HOME}/fe}"
export STARROCKS_BE_HOME="${STARROCKS_BE_HOME:-${STARROCKS_PACKAGE_HOME}/be}"
export STARROCKS_FE_MYSQL_PORT="${STARROCKS_FE_MYSQL_PORT:-9030}"
export STARROCKS_FE_HTTP_PORT="${STARROCKS_FE_HTTP_PORT:-8030}"
export STARROCKS_BE_HTTP_PORT="${STARROCKS_BE_HTTP_PORT:-8040}"
export STARROCKS_BE_BRPC_PORT="${STARROCKS_BE_BRPC_PORT:-8060}"
export STARROCKS_BE_HEARTBEAT_PORT="${STARROCKS_BE_HEARTBEAT_PORT:-9050}"
export STARROCKS_BE_THRIFT_PORT="${STARROCKS_BE_THRIFT_PORT:-9060}"
export STARROCKS_BE_USE_QEMU="${STARROCKS_BE_USE_QEMU:-1}"
export STARROCKS_NO_NATIVE_FALLBACK="${STARROCKS_NO_NATIVE_FALLBACK:-1}"
export STARROCKS_RESET_LOCK_FILE="${STARROCKS_RESET_LOCK_FILE:-/tmp/starrocks_reset.lock}"
export STARROCKS_RESET_TRACE_LOG="${STARROCKS_RESET_TRACE_LOG:-/workspace/logs/starrocks_reset_trace.log}"

if [[ -e /workspace/bld_griffin_dynamic && ! -e /workspace/bld_griffin ]]; then
  ln -sfn /workspace/bld_griffin_dynamic /workspace/bld_griffin
fi

mkdir -p /workspace/logs /workspace/fuzzing /workspace/libraries

if [[ ! -f /workspace/libraries/libmyodbc8a.so && -f /repo/docker/mysql/libraries/libmyodbc8a.so ]]; then
  ln -sfn /repo/docker/mysql/libraries/libmyodbc8a.so /workspace/libraries/libmyodbc8a.so
fi

export LD_LIBRARY_PATH="/workspace/libraries/private:/workspace/bld_griffin:${LD_LIBRARY_PATH:-}"

official_squirrel_root="/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/squirrel_original/squirrel"
official_mysql_mutator="${official_squirrel_root}/libmysql_mutator.so"
official_mysql_seed_dir="${official_squirrel_root}/squirrel/data/fuzz_root/mysql_input"
projection_trimmer_so="/workspace/bld_griffin/custom_mutator/libsingle_select_projection_trimmer.so"

# Official Squirrel MySQL mutator depends on Abseil shared libs under this tree.
absl_root="${official_squirrel_root}/third_party/abseil-cpp/absl"
for absl_subdir in strings base numeric; do
  if [[ -d "${absl_root}/${absl_subdir}" ]]; then
    export LD_LIBRARY_PATH="${absl_root}/${absl_subdir}:${LD_LIBRARY_PATH:-}"
  fi
done

# Keep StarRocks default fuzz path aligned with the Griffin MySQL baseline:
# official-squirrel-mysql -> single-select -> single-select-projection-trimmer.
export SQLSIM_OFFICIAL_SQUIRREL_DB="${SQLSIM_OFFICIAL_SQUIRREL_DB:-mysql}"
export SQLSIM_OFFICIAL_SQUIRREL_MUTATOR_DIR="${SQLSIM_OFFICIAL_SQUIRREL_MUTATOR_DIR:-${official_squirrel_root}}"
mutator_chain_default="/workspace/bld_griffin/custom_mutator/libwait_for_shmid.so;${official_mysql_mutator};/workspace/bld_griffin/custom_mutator/libsingle_select_converter.so;${projection_trimmer_so}"
export AFL_CUSTOM_MUTATOR_LIBRARY="${AFL_CUSTOM_MUTATOR_LIBRARY:-${mutator_chain_default}}"

# Replace the image-local placeholder seed with the MySQL baseline seed corpus.
if [[ -d "${official_mysql_seed_dir}" ]]; then
  if [[ -L /workspace/seeds ]]; then
    current_seed_target="$(readlink -f /workspace/seeds 2>/dev/null || true)"
  else
    current_seed_target=""
  fi
  if [[ "${current_seed_target}" != "${official_mysql_seed_dir}" ]]; then
    rm -rf /workspace/seeds
    ln -sfn "${official_mysql_seed_dir}" /workspace/seeds
  fi
else
  mkdir -p /workspace/seeds
fi

export SQLSIM_SINGLE_SELECT_DIALECT="${SQLSIM_SINGLE_SELECT_DIALECT:-mysql}"
export SQLSIM_FUZZ_DSN_TARGET="${SQLSIM_FUZZ_DSN_TARGET:-dsnForFuzzerSelectOnly}"
export SQLSIM_TRIM_DSN_NAME="${SQLSIM_TRIM_DSN_NAME:-dsnForFuzzerSelectOnly}"
export SQLSIM_AFL_MASTER_SLAVE_SETTING="${SQLSIM_AFL_MASTER_SLAVE_SETTING:--M default}"
export SQLSIM_DISABLE_INTERNAL_SHM="${SQLSIM_DISABLE_INTERNAL_SHM:-1}"
export SQLSIM_TIMEOUT_MS="${SQLSIM_TIMEOUT_MS:-1000}"
export SQLSIM_AFL_LOOP_COUNT="${SQLSIM_AFL_LOOP_COUNT:-1000}"
export SQLSIM_AFLPP_DISABLE_DRY_RUN="${SQLSIM_AFLPP_DISABLE_DRY_RUN:-1}"
export SQLSIM_AFLPP_DISABLE_SYNC_BITMAP="${SQLSIM_AFLPP_DISABLE_SYNC_BITMAP:-1}"
