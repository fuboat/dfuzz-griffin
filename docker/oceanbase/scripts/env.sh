#!/bin/bash

[[ -n $GRIFFIN_CONTAINER ]] || { echo "the script should run in griffin docker container."; exit 1; }

# OceanBase observer is instrumented with ~5.05M edges. Keep SQLSIM map-size
# defaults aligned so observer can safely attach to AFL main shared bitmap.
export LEGO_MAP_SIZE_DEFAULT_VALUE=5050296

# Keep OceanBase layout compatible with docker/common/scripts/run_fuzz.sh.
if [[ -e /workspace/bld_griffin_dynamic && ! -e /workspace/bld_griffin ]]; then
  ln -sfn /workspace/bld_griffin_dynamic /workspace/bld_griffin
fi

official_squirrel_root="/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/squirrel_original/squirrel"
official_mysql_seed_dir="${official_squirrel_root}/squirrel/data/fuzz_root/mysql_input"

if [[ ! -e /workspace/configs && -d /repo/docker/oceanbase/configs ]]; then
  ln -sfn /repo/docker/oceanbase/configs /workspace/configs
fi

if [[ ! -e /workspace/libraries && -d /repo/docker/oceanbase/libraries ]]; then
  ln -sfn /repo/docker/oceanbase/libraries /workspace/libraries
fi

if [[ -d "$official_mysql_seed_dir" ]]; then
  if [[ -L /workspace/seeds ]]; then
    current_seed_target="$(readlink -f /workspace/seeds 2>/dev/null || true)"
  else
    current_seed_target=""
  fi
  if [[ "${current_seed_target}" != "${official_mysql_seed_dir}" ]]; then
    rm -rf /workspace/seeds
    ln -sfn "$official_mysql_seed_dir" /workspace/seeds
  fi
elif [[ ! -e /workspace/seeds ]]; then
  if [[ -d /tmp/oceanbase_seeds ]]; then
    ln -sfn /tmp/oceanbase_seeds /workspace/seeds
  else
    mkdir -p /workspace/seeds
  fi
fi

# Some OceanBase lab containers only ship AFL++ under /root/AFLplusplus.
mkdir -p /workspace/binaries
if [[ ! -e /workspace/binaries/AFLplusplus_modified && -d /root/AFLplusplus ]]; then
  ln -sfn /root/AFLplusplus /workspace/binaries/AFLplusplus_modified
fi

# Ensure attaching_all_child is available in the standard /workspace path.
if [[ ! -e /workspace/binaries/attaching_all_child && -x /repo/docker/common/binaries/attaching_all_child ]]; then
  ln -sfn /repo/docker/common/binaries/attaching_all_child /workspace/binaries/attaching_all_child
fi

# Keep the variable consistent with docker/common/scripts/run_fuzz.sh expectations.
if [[ -x /workspace/binaries/AFLplusplus_modified/afl-fuzz ]]; then
  export GRIFFIN_AFLPP_PATH=/workspace/binaries/AFLplusplus_modified
fi

# Prefer Griffin-built jemalloc (configured with --disable-initial-exec-tls)
# over the system libjemalloc to avoid dlopen static TLS failures.
jemalloc_lib_dir="/workspace/bld_griffin_dynamic/jemalloc_build/lib"
if [[ -d "$jemalloc_lib_dir" ]]; then
  export LD_LIBRARY_PATH="$jemalloc_lib_dir:${LD_LIBRARY_PATH:-}"
fi

# Official Squirrel MySQL mutator depends on Abseil shared libs under this tree.
absl_root="${official_squirrel_root}/third_party/abseil-cpp/absl"
for absl_subdir in strings base numeric; do
  if [[ -d "$absl_root/$absl_subdir" ]]; then
    export LD_LIBRARY_PATH="$absl_root/$absl_subdir:${LD_LIBRARY_PATH:-}"
  fi
done

# Match Griffin official raw Squirrel flow: let run_fuzz.sh auto-generate
# SQUIRREL_CONFIG when these two env vars are present.
export SQLSIM_OFFICIAL_SQUIRREL_DB="${SQLSIM_OFFICIAL_SQUIRREL_DB:-mysql}"
export SQLSIM_OFFICIAL_SQUIRREL_MUTATOR_DIR="${SQLSIM_OFFICIAL_SQUIRREL_MUTATOR_DIR:-${official_squirrel_root}}"

# Keep OceanBase default fuzz path aligned with Griffin MySQL baseline.
# wait_for_shmid is kept as a lightweight pre-step to publish AFL main bitmap
# shmid before projection-trimmer touches ODBC.
export AFL_CUSTOM_MUTATOR_LIBRARY="/workspace/bld_griffin/custom_mutator/libwait_for_shmid.so;/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/squirrel_original/squirrel/libmysql_mutator.so;/workspace/bld_griffin/custom_mutator/libsingle_select_converter.so;/workspace/bld_griffin/custom_mutator/libsingle_select_projection_trimmer.so"
export SQLSIM_SINGLE_SELECT_DIALECT="${SQLSIM_SINGLE_SELECT_DIALECT:-mysql}"
export SQLSIM_FUZZ_DSN_TARGET="${SQLSIM_FUZZ_DSN_TARGET:-dsnForFuzzerSelectOnly}"
export SQLSIM_TRIM_DSN_NAME="${SQLSIM_TRIM_DSN_NAME:-dsnForFuzzerSelectOnly}"
# Allow standard start_all restarts to safely resume existing AFL output dirs
# instead of aborting on "At-risk data found".
export AFL_AUTORESUME="${AFL_AUTORESUME:-1}"
# Bring OceanBase service up before AFL dry-run to avoid startup-time
# connection-refused aborts when large corpus resume delays wait_for_shmid.
export OB_RUN_FUZZ_PRESTART_RESET="${OB_RUN_FUZZ_PRESTART_RESET:-1}"
export SQLSIM_AFL_MAIN_SHMID_PATH="${SQLSIM_AFL_MAIN_SHMID_PATH:-/tmp/oceanbase_afl_main_shmid}"
export SQLSIM_WAIT_FOR_SHMID_OUTPUT_PATH="${SQLSIM_WAIT_FOR_SHMID_OUTPUT_PATH:-$SQLSIM_AFL_MAIN_SHMID_PATH}"
export SQLSIM_WAIT_FOR_SHMID_ACK_PATH="${SQLSIM_WAIT_FOR_SHMID_ACK_PATH:-/tmp/oceanbase_wait_for_shmid.ready}"
# OceanBase mutator startup can take >60s when resuming large corpora, so keep
# wait_for_shmid rebind waiting until main AFL shmid is actually published.
export SQLSIM_WAIT_FOR_SHMID_ACK_TIMEOUT_MS="${SQLSIM_WAIT_FOR_SHMID_ACK_TIMEOUT_MS:-120000}"
# Rebind worker wait timeout for discovering a valid AFL main shmid.
# 0 means wait indefinitely.
export OBSERVER_REBIND_WAIT_TIMEOUT_MS="${OBSERVER_REBIND_WAIT_TIMEOUT_MS:-0}"
export OBSERVER_ATTACHING_ALL_CHILD_BIN="${OBSERVER_ATTACHING_ALL_CHILD_BIN:-/workspace/binaries/attaching_all_child}"

# OceanBase should bind observer to the AFL main bitmap, not Griffin's internal
# relay bitmap. Keep the internal-shmid path unset because autodriver currently
# treats a non-empty SQLSIM_SHMID_OUTPUT_PATH as "must create internal shm"
# regardless of SQLSIM_DISABLE_INTERNAL_SHM.
export SQLSIM_DISABLE_INTERNAL_SHM="${SQLSIM_DISABLE_INTERNAL_SHM:-1}"
unset SQLSIM_SHMID_OUTPUT_PATH

# Keep projection trimmer startup robust when /tmp/wait_for_shmid is stale in
# long-lived OceanBase fuzz containers. AFL still collects target coverage.
export SQLSIM_TRIM_SKIP_COVERAGE_DEBUG="${SQLSIM_TRIM_SKIP_COVERAGE_DEBUG:-1}"

# Avoid autodriver's initial SIGSTOP handshake path, which can leave child
# workers in stopped state and stall fuzzer_stats updates in OceanBase runs.
export DISABLE_TIMEOUT="${DISABLE_TIMEOUT:-1}"

# Allow overriding the ODBC driver preload path from caller environment.
export SQLSIM_ODBC_DRIVER_PRELOAD_PATH="${SQLSIM_ODBC_DRIVER_PRELOAD_PATH:-/workspace/libraries/libmyodbc8a.so}"

# unixODBC + MySQL ODBC in the OceanBase lab container behaves differently
# when ODBCINI points at the symlink chain from the common base_env.sh.
# Materialize a real file so isql and Griffin read the same config path.
oceanbase_odbc_ini=/tmp/oceanbase_odbc.ini
cp /workspace/configs/odbc.ini "$oceanbase_odbc_ini"
chmod 644 "$oceanbase_odbc_ini"
export ODBCINI="$oceanbase_odbc_ini"
rm -f /root/.odbc.ini
cp "$oceanbase_odbc_ini" /root/.odbc.ini

# Some OceanBase lab containers do not include /workspace/binaries copy.
if [[ ! -x "${GRIFFIN_AFLPP_PATH%/}/afl-fuzz" && -x /root/AFLplusplus/afl-fuzz ]]; then
  export GRIFFIN_AFLPP_PATH=/root/AFLplusplus
fi

export GRIFFIN_START_ALL_EXTRA_PATTERNS="${GRIFFIN_START_ALL_EXTRA_PATTERNS:-/workspace/binaries/attaching_all_child .*/observer}"
export GRIFFIN_START_ALL_EXTRA_NAMES="${GRIFFIN_START_ALL_EXTRA_NAMES:-observer}"
export GRIFFIN_START_ALL_RM_FILES="${GRIFFIN_START_ALL_RM_FILES:-/tmp/oceanbase_afl_main_shmid /tmp/oceanbase_wait_for_shmid.ready}"

if [[ "${OB_CLEAN_FUZZ_OUTPUT_ON_START:-1}" == "1" ]]; then
  export GRIFFIN_START_ALL_RM_DIRS="${GRIFFIN_START_ALL_RM_DIRS:-/workspace/fuzzing/fuzz_out_dir/default /workspace/fuzzing/fuzz_out_dir/default.* /workspace/fuzzing/fuzz_out_dir/default_*}"
fi
