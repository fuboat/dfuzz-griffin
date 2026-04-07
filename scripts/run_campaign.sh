#!/bin/bash

set -euo pipefail

SCRIPT_DIR=$(dirname -- "$(readlink -f -- "$0")")
REPO_ROOT=$(readlink -f -- "$SCRIPT_DIR/..")
RUNNER="$REPO_ROOT/docker/common/host_scripts/fuzz_dbms_with_specific_seeds.sh"

SUPPORTED_DBMS=(
    clickhouse
    dameng
    duckdb
    firebird
    greatsql
    griddb
    mariadb
    mariadbAsan
    mariadbAsan-11.4.1
    monetdb
    mysql
    mysql-5.7
    mysqlAsan
    oceanbase
    postgres
    starrocks
    sqlite
    virtuoso
)

declare -A DB_IMAGES=(
    [clickhouse]="griffin_clickhouse"
    [dameng]="griffin_dameng"
    [duckdb]="griffin_duckdb"
    [firebird]="griffin_firebird"
    [greatsql]="griffin_greatsql"
    [griddb]="griffin_griddb"
    [mariadb]="griffin_mariadb"
    [mariadbAsan]="griffin_mariadb_asan"
    [mariadbAsan-11.4.1]="griffin_mariadb_asan"
    [monetdb]="griffin_monetdb"
    [mysql]="griffin_mysql"
    [mysql-5.7]="griffin_mysql57"
    [mysqlAsan]="griffin_mysql_asan"
    [oceanbase]="griffin_oceanbase"
    [postgres]="griffin_postgres"
    [starrocks]="griffin_starrocks"
    [sqlite]="griffin_sqlite"
    [virtuoso]="griffin_virtuoso"
)

declare -A DB_BUILD_FILES=(
    [clickhouse]="docker/clickhouse/build.sh"
    [dameng]="docker/dameng/build.sh"
    [duckdb]="docker/duckdb/build.sh"
    [firebird]="docker/firebird/build.sh"
    [greatsql]="docker/greatsql/build.sh"
    [griddb]="docker/griddb/build.sh"
    [mariadb]="docker/mariadb/build.sh"
    [mariadbAsan]="docker/mariadbAsan/build.sh"
    [mariadbAsan-11.4.1]="docker/mariadbAsan-11.4.1/build.sh"
    [monetdb]="docker/monetdb/build.sh"
    [mysql]="docker/mysql/build.sh"
    [mysql-5.7]="docker/mysql-5.7/build.sh"
    [mysqlAsan]="docker/mysqlAsan/build.sh"
    [oceanbase]="docker/oceanbase/build.sh"
    [postgres]="docker/postgres/build.sh"
    [starrocks]="docker/starrocks/build.sh"
    [sqlite]="docker/sqlite/build.sh"
    [virtuoso]="docker/virtuoso/build.sh"
)

declare -A DB_ODBC_FILES=(
    [clickhouse]="docker/clickhouse/configs/odbc.ini"
    [dameng]="docker/dameng/configs/odbc.ini"
    [duckdb]="docker/duckdb/configs/odbc.ini"
    [firebird]="docker/firebird/configs/odbc.ini"
    [greatsql]="docker/greatsql/configs/odbc.ini"
    [griddb]="docker/griddb/configs/odbc.ini"
    [mariadb]="docker/mariadb/configs/odbc.ini"
    [mariadbAsan]="docker/mariadbAsan/configs/odbc.ini"
    [mariadbAsan-11.4.1]="docker/mariadbAsan-11.4.1/configs/odbc.ini"
    [monetdb]="docker/monetdb/configs/odbc.ini"
    [mysql]="docker/mysql/configs/odbc.ini"
    [mysql-5.7]="docker/mysql-5.7/configs/odbc.ini"
    [mysqlAsan]="docker/mysqlAsan/configs/odbc.ini"
    [oceanbase]="docker/oceanbase/configs/odbc.ini"
    [postgres]="docker/postgres/configs/odbc.ini"
    [starrocks]="docker/starrocks/configs/odbc.ini"
    [sqlite]="docker/sqlite/configs/odbc.ini"
    [virtuoso]="docker/virtuoso/configs/odbc.ini"
)

MUTATOR_ALIAS_ORDER=(
    griffin
    single-select
    sqlsim-trimmer
    single-select-projection-trimmer
    wait-for-shmid
    print-shmid
    official-squirrel-mysql
    official-squirrel-sqlite
    official-squirrel-postgres
    squirrel-mysql
    squirrel-sqlite
    squirrel-postgres
)

declare -A MUTATOR_ALIASES=(
    [griffin]="/workspace/bld_griffin/custom_mutator/libmerge_odbc_ver_dynamic.so"
    [single-select]="/workspace/bld_griffin/custom_mutator/libsingle_select_converter.so"
    [sqlsim-trimmer]="/workspace/bld_griffin/custom_mutator/libsqlsim_trimmer.so"
    [single-select-projection-trimmer]="/workspace/bld_griffin/custom_mutator/libsingle_select_projection_trimmer.so"
    [wait-for-shmid]="/workspace/bld_griffin/custom_mutator/libwait_for_shmid.so"
    [print-shmid]="/workspace/bld_griffin/custom_mutator/libprint_shmid.so"
    [official-squirrel-mysql]="/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/squirrel_original/squirrel/libmysql_mutator.so"
    [official-squirrel-sqlite]="/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/squirrel_original/squirrel/libsqlite_mutator.so"
    [official-squirrel-postgres]="/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/squirrel_original/squirrel/libpostgresql_mutator.so"
    [squirrel-mysql]="/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_mysql.so"
    [squirrel-sqlite]="/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_sqlite.so"
    [squirrel-postgres]="/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_postgres.so"
)

fail() {
    echo "Error: $*" >&2
    exit 1
}

join_by() {
    local delimiter="$1"
    shift
    local result=""
    local item

    for item in "$@"; do
        if [[ -z "$result" ]]; then
            result="$item"
        else
            result+="${delimiter}${item}"
        fi
    done

    printf '%s' "$result"
}

print_command() {
    printf '%q ' "$@"
    echo
}

read_dsn_sections() {
    sed -n 's/^\[\(.*\)\]$/\1/p' "$1"
}

validate_supported_dbms() {
    local dbms_name="$1"

    if [[ -z "${DB_IMAGES[$dbms_name]+x}" ]]; then
        fail "Unsupported --dbms '$dbms_name'. Available: $(join_by ', ' "${SUPPORTED_DBMS[@]}")"
    fi
}

resolve_single_select_dialect_for_dbms() {
    local dbms_name="$1"

    case "$dbms_name" in
    mysql|mysql-5.7|mysqlAsan|mariadb|mariadbAsan|mariadbAsan-11.4.1|greatsql|starrocks)
        printf '%s' "mysql"
        ;;
    postgres)
        printf '%s' "postgresql"
        ;;
    *)
        printf '%s' "standard"
        ;;
    esac
}

resolve_mutator() {
    local spec="$1"

    if [[ -n "${MUTATOR_ALIASES[$spec]+x}" ]]; then
        RESOLVED_MUTATOR_PATH="${MUTATOR_ALIASES[$spec]}"
        return 0
    fi

    [[ "$spec" == /* ]] || fail "Custom mutator paths must be absolute container paths: $spec"
    [[ "$spec" == *.so ]] || fail "Custom mutator paths must point to a .so file: $spec"
    [[ "$spec" != *"'"* ]] || fail "Custom mutator paths may not contain single quotes: $spec"

    RESOLVED_MUTATOR_PATH="$spec"
}

detect_official_squirrel_db() {
    local path="$1"
    local basename_path

    [[ "$path" == *"/squirrel_original/squirrel/"* ]] || return 1
    basename_path=$(basename "$path")

    case "$basename_path" in
    libmysql_mutator.so)
        OFFICIAL_SQUIRREL_DB="mysql"
        ;;
    libpostgresql_mutator.so)
        OFFICIAL_SQUIRREL_DB="postgresql"
        ;;
    libsqlite_mutator.so)
        OFFICIAL_SQUIRREL_DB="sqlite"
        ;;
    *)
        return 1
        ;;
    esac

    OFFICIAL_SQUIRREL_MUTATOR_DIR=$(dirname "$path")
}

validate_official_squirrel_support() {
    local image_name="$1"
    local db_name="$2"
    local mutator_dir="$3"
    local test_cmd=""

    case "$db_name" in
    mysql)
        test_cmd="test -d '$mutator_dir/squirrel/data/fuzz_root/mysql_init_lib' && test -f '$mutator_dir/squirrel/data/fuzz_root/global_data_lib_mysql'"
        ;;
    postgresql)
        test_cmd="test -d '$mutator_dir/squirrel/data/fuzz_root/pqsql_init_lib' && test -f '$mutator_dir/squirrel/data/fuzz_root/global_data_lib_pqsql'"
        ;;
    sqlite)
        test_cmd="test -d '$mutator_dir/squirrel/data/fuzz_root/init_lib' && test -f '$mutator_dir/squirrel/data/fuzz_root/pragma'"
        ;;
    *)
        fail "Unsupported official Squirrel database '$db_name'"
        ;;
    esac

    if ! docker run --rm --entrypoint /bin/sh "$image_name" -c "$test_cmd" >/dev/null 2>&1; then
        fail "Official Squirrel support files not found inside image '$image_name' for '$db_name' under: $mutator_dir/squirrel/data/fuzz_root"
    fi
}

print_dbms_list() {
    local dbms_name

    for dbms_name in "${SUPPORTED_DBMS[@]}"; do
        printf '%s\t%s\n' "$dbms_name" "${DB_IMAGES[$dbms_name]}"
    done
}

print_mutator_list() {
    local alias_name

    for alias_name in "${MUTATOR_ALIAS_ORDER[@]}"; do
        printf '%s\t%s\n' "$alias_name" "${MUTATOR_ALIASES[$alias_name]}"
    done
}

print_dsn_list() {
    local dbms_name="$1"
    local odbc_file=""

    validate_supported_dbms "$dbms_name"
    odbc_file="$REPO_ROOT/${DB_ODBC_FILES[$dbms_name]}"
    [[ -f "$odbc_file" ]] || fail "Expected ODBC config not found: $odbc_file"

    read_dsn_sections "$odbc_file"
}

usage() {
    cat <<EOF
Usage: $(basename "$0") --dbms NAME --seed-dir DIR [options]

Options:
  --dbms NAME           Target DBMS. Use --list-dbms to inspect supported values.
  --seed-dir DIR        Seed directory on the host. Can be passed multiple times.
  --mutator VALUE       Alias or absolute container path to a .so. Can be passed multiple times.
  --dsn-target NAME     DSN section from docker/<db>/configs/odbc.ini. Default: dsnForFuzzer.
  --run-name NAME       Suffix used in the container name. Default: <dbms>-<utc timestamp>.
  --cmin                Run the existing cmin flow before fuzzing.
  -e, --env KEY=VALUE   Extra environment variable to pass into docker run. Repeatable.
  -v, --volume SPEC     Extra read-only bind mount in HOST_PATH:CONTAINER_PATH:ro format. Repeatable.
  --yes                 Skip the confirmation prompt.
  --dry-run             Validate everything and print the delegated runner command.
  --list-dbms           Print supported DBMS values and exit.
  --list-mutators       Print built-in mutator aliases and exit.
  --list-dsns DBMS      Print DSN sections for the selected DBMS and exit.
  -h, --help            Show this help message.

Examples:
  $(basename "$0") --dbms postgres --seed-dir docker/metadata_collector/input-set_with_zero/postgres
  $(basename "$0") --dbms mysql --seed-dir /tmp/seeds --mutator squirrel-sqlite --env SQUIRREL_DISABLE_MERGE=1 --yes
  $(basename "$0") --dbms postgres --seed-dir /tmp/seeds --mutator griffin --mutator single-select --yes
EOF
}

dbms=""
dsn_target="dsnForFuzzer"
run_name=""
assume_yes=0
dry_run=0
cmin=0
list_dbms_only=0
list_mutators_only=0
list_dsns_dbms=""

declare -a seed_dirs=()
declare -a mutator_specs=()
declare -a extra_env_assignments=()
declare -a extra_volume_specs=()
declare -a auto_env_assignments=()

options=$(getopt -o he:v: --long help,list-dbms,list-mutators,list-dsns:,dbms:,seed-dir:,mutator:,dsn-target:,run-name:,cmin,env:,volume:,yes,dry-run -- "$@") || exit 1
eval set -- "$options"

while true; do
    case "$1" in
    --dbms)
        dbms="$2"
        shift 2
        ;;
    --seed-dir)
        seed_dirs+=("$2")
        shift 2
        ;;
    --mutator)
        mutator_specs+=("$2")
        shift 2
        ;;
    --dsn-target)
        dsn_target="$2"
        shift 2
        ;;
    --run-name)
        run_name="$2"
        shift 2
        ;;
    --cmin)
        cmin=1
        shift 1
        ;;
    -e|--env)
        extra_env_assignments+=("$2")
        shift 2
        ;;
    -v|--volume)
        extra_volume_specs+=("$2")
        shift 2
        ;;
    --yes)
        assume_yes=1
        shift 1
        ;;
    --dry-run)
        dry_run=1
        shift 1
        ;;
    --list-dbms)
        list_dbms_only=1
        shift 1
        ;;
    --list-mutators)
        list_mutators_only=1
        shift 1
        ;;
    --list-dsns)
        list_dsns_dbms="$2"
        shift 2
        ;;
    -h|--help)
        usage
        exit 0
        ;;
    --)
        shift
        break
        ;;
    *)
        fail "Unknown option: $1"
        ;;
    esac
done

if [[ $list_dbms_only -eq 1 ]]; then
    print_dbms_list
fi

if [[ $list_mutators_only -eq 1 ]]; then
    print_mutator_list
fi

if [[ -n "$list_dsns_dbms" ]]; then
    print_dsn_list "$list_dsns_dbms"
fi

if [[ $list_dbms_only -eq 1 || $list_mutators_only -eq 1 || -n "$list_dsns_dbms" ]]; then
    exit 0
fi

[[ -n "$dbms" ]] || fail "--dbms is required."
validate_supported_dbms "$dbms"
[[ ${#seed_dirs[@]} -gt 0 ]] || fail "At least one --seed-dir is required."
[[ -f "$RUNNER" ]] || fail "Expected runner script not found: $RUNNER"

build_file="$REPO_ROOT/${DB_BUILD_FILES[$dbms]}"
odbc_file="$REPO_ROOT/${DB_ODBC_FILES[$dbms]}"
image="${DB_IMAGES[$dbms]}"
container_run_fuzz_script="$REPO_ROOT/docker/common/scripts/run_fuzz.sh"

[[ -f "$build_file" ]] || fail "Expected build script not found: $build_file"
[[ -f "$odbc_file" ]] || fail "Expected ODBC config not found: $odbc_file"
[[ -f "$container_run_fuzz_script" ]] || fail "Expected run_fuzz.sh not found: $container_run_fuzz_script"

mapfile -t dsn_sections < <(read_dsn_sections "$odbc_file")
[[ ${#dsn_sections[@]} -gt 0 ]] || fail "No DSN sections found in $odbc_file"

if ! printf '%s\n' "${dsn_sections[@]}" | grep -Fxq -- "$dsn_target"; then
    fail "Unknown --dsn-target '$dsn_target' for $dbms. Available: $(join_by ', ' "${dsn_sections[@]}")"
fi

if [[ -z "$run_name" ]]; then
    run_name="${dbms}-$(date -u +%Y%m%d-%H%M%S)"
fi

if [[ ! "$run_name" =~ ^[A-Za-z0-9][A-Za-z0-9_.-]*$ ]]; then
    fail "Invalid --run-name '$run_name'. Use only letters, digits, '.', '_' and '-'."
fi

container_name="${image}_${run_name}"

declare -a abs_seed_dirs=()
has_seed_file=0
for seed_dir in "${seed_dirs[@]}"; do
    [[ -d "$seed_dir" ]] || fail "Seed directory does not exist: $seed_dir"
    [[ -r "$seed_dir" ]] || fail "Seed directory is not readable: $seed_dir"

    abs_seed_dir=$(readlink -f -- "$seed_dir")
    abs_seed_dirs+=("$abs_seed_dir")

    if find "$abs_seed_dir" -type f -print -quit | grep -q .; then
        has_seed_file=1
    fi
done

[[ $has_seed_file -eq 1 ]] || fail "Seed directories do not contain any files."

if [[ ${#mutator_specs[@]} -eq 0 ]]; then
    mutator_specs=(griffin)
fi

declare -A seen_env_keys=()
for assignment in "${extra_env_assignments[@]}"; do
    [[ "$assignment" == *=* ]] || fail "Invalid --env '$assignment'. Expected KEY=VALUE."

    env_key="${assignment%%=*}"
    if [[ ! "$env_key" =~ ^[A-Za-z_][A-Za-z0-9_]*$ ]]; then
        fail "Invalid environment variable name in --env '$assignment'."
    fi

    if [[ "$env_key" == "AFL_CUSTOM_MUTATOR_LIBRARY" || "$env_key" == "SQLSIM_FUZZ_DSN_TARGET" ]]; then
        fail "Do not pass $env_key through --env. Use --mutator or --dsn-target instead."
    fi

    if [[ -n "${seen_env_keys[$env_key]+x}" ]]; then
        fail "Duplicate --env key '$env_key'."
    fi

    seen_env_keys[$env_key]=1
done

declare -a resolved_volume_specs=()
for volume_spec in "${extra_volume_specs[@]}"; do
    IFS=':' read -r host_path container_path mount_mode extra_part <<< "$volume_spec"
    if [[ -z "$host_path" || -z "$container_path" || -z "$mount_mode" || -n "$extra_part" ]]; then
        fail "Invalid --volume '$volume_spec'. Expected HOST_PATH:CONTAINER_PATH:ro."
    fi

    if [[ "$mount_mode" != "ro" ]]; then
        fail "Only read-only --volume mounts are allowed. Use :ro in '$volume_spec'."
    fi

    if [[ "$container_path" != /* ]]; then
        fail "Container path in --volume must be absolute: $volume_spec"
    fi

    if [[ ! -e "$host_path" ]]; then
        fail "Host path in --volume does not exist: $host_path"
    fi

    if [[ ! -r "$host_path" ]]; then
        fail "Host path in --volume is not readable: $host_path"
    fi

    abs_host_path=$(readlink -f -- "$host_path")
    resolved_volume_specs+=("$abs_host_path:$container_path:ro")
done

declare -a resolved_mutator_paths=()
declare -a resolved_mutator_labels=()
official_squirrel_db=""
official_squirrel_mutator_dir=""
single_select_dialect_value=""
uses_single_select_projection_trimmer=0
uses_single_select_mode=0
declare -A seen_env_values=()
for assignment in "${extra_env_assignments[@]}"; do
    env_key="${assignment%%=*}"
    env_value="${assignment#*=}"
    seen_env_values[$env_key]="$env_value"
done
for mutator_spec in "${mutator_specs[@]}"; do
    resolve_mutator "$mutator_spec"
    resolved_mutator_paths+=("$RESOLVED_MUTATOR_PATH")

    if [[ -n "${MUTATOR_ALIASES[$mutator_spec]+x}" ]]; then
        resolved_mutator_labels+=("$mutator_spec => $RESOLVED_MUTATOR_PATH")
    else
        resolved_mutator_labels+=("$RESOLVED_MUTATOR_PATH")
    fi

    if [[ "$(basename -- "$RESOLVED_MUTATOR_PATH")" == "libsingle_select_projection_trimmer.so" ]]; then
        uses_single_select_projection_trimmer=1
    fi
    if [[ "$(basename -- "$RESOLVED_MUTATOR_PATH")" == "libsingle_select_projection_trimmer.so" ||
          "$(basename -- "$RESOLVED_MUTATOR_PATH")" == "libsingle_select_converter.so" ]]; then
        uses_single_select_mode=1
    fi

    if detect_official_squirrel_db "$RESOLVED_MUTATOR_PATH"; then
        if [[ -n "$official_squirrel_db" && "$official_squirrel_db" != "$OFFICIAL_SQUIRREL_DB" ]]; then
            fail "Cannot mix multiple official raw Squirrel databases in one run: $official_squirrel_db and $OFFICIAL_SQUIRREL_DB"
        fi
        official_squirrel_db="$OFFICIAL_SQUIRREL_DB"
        official_squirrel_mutator_dir="$OFFICIAL_SQUIRREL_MUTATOR_DIR"
    fi
done

if [[ $uses_single_select_mode -eq 1 ]]; then
    if [[ -z "${seen_env_keys[SQLSIM_SINGLE_SELECT_DIALECT]+x}" ]]; then
        fail "single-select mode requires -e SQLSIM_SINGLE_SELECT_DIALECT=<mysql|postgresql|standard>"
    fi
    single_select_dialect_value="${seen_env_values[SQLSIM_SINGLE_SELECT_DIALECT]}"
    if [[ -z "$single_select_dialect_value" ]]; then
        fail "SQLSIM_SINGLE_SELECT_DIALECT must not be empty when single-select mode is enabled."
    fi
fi

command -v docker >/dev/null 2>&1 || fail "docker command not found in PATH."
docker info >/dev/null 2>&1 || fail "Cannot connect to the Docker daemon."
docker image inspect "$image" >/dev/null 2>&1 || fail "Docker image '$image' not found. Build it with: bash $build_file"

if docker ps -a --format '{{.Names}}' | grep -Fxq -- "$container_name"; then
    fail "Container '$container_name' already exists."
fi

for mutator_path in "${resolved_mutator_paths[@]}"; do
    if ! docker run --rm --entrypoint /bin/sh "$image" -c "test -f '$mutator_path'" >/dev/null 2>&1; then
        fail "Mutator library not found inside image '$image': $mutator_path"
    fi
done

if [[ -n "$official_squirrel_db" ]]; then
    validate_official_squirrel_support "$image" "$official_squirrel_db" "$official_squirrel_mutator_dir"
fi

mutator_library=$(join_by ';' "${resolved_mutator_paths[@]}")

docker_env_tokens=(-e "AFL_CUSTOM_MUTATOR_LIBRARY=$mutator_library" -e "SQLSIM_FUZZ_DSN_TARGET=$dsn_target")
if [[ $uses_single_select_projection_trimmer -eq 1 ]]; then
    trim_dialect="$single_select_dialect_value"
    if [[ -z "$trim_dialect" ]]; then
        trim_dialect=$(resolve_single_select_dialect_for_dbms "$dbms")
    fi
    if [[ -z "${seen_env_keys[SQLSIM_TRIM_DSN_NAME]+x}" ]]; then
        auto_env_assignments+=("SQLSIM_TRIM_DSN_NAME=$dsn_target")
    fi
    if [[ -z "${seen_env_keys[SQLSIM_TRIM_SKIP_INIT_FILE]+x}" ]]; then
        auto_env_assignments+=("SQLSIM_TRIM_SKIP_INIT_FILE=1")
    fi
    if [[ -z "${seen_env_keys[SQLSIM_SQLGLOT_DIALECT]+x}" ]]; then
        auto_env_assignments+=("SQLSIM_SQLGLOT_DIALECT=$trim_dialect")
    fi
    if [[ -z "${seen_env_keys[SQLSIM_PY_SCRIPT_PATH]+x}" ]]; then
        auto_env_assignments+=("SQLSIM_PY_SCRIPT_PATH=/workspace/scripts/python_trimmer/trimmer.py")
    fi
    if [[ -z "${seen_env_keys[SQLSIM_PY_MODULE_NAME]+x}" ]]; then
        auto_env_assignments+=("SQLSIM_PY_MODULE_NAME=trimmer")
    fi
fi
for assignment in "${auto_env_assignments[@]}"; do
    docker_env_tokens+=(-e "$assignment")
done
if [[ -n "$official_squirrel_db" ]]; then
    docker_env_tokens+=(
        -e "SQLSIM_OFFICIAL_SQUIRREL_DB=$official_squirrel_db"
        -e "SQLSIM_OFFICIAL_SQUIRREL_MUTATOR_DIR=$official_squirrel_mutator_dir"
        -v "$container_run_fuzz_script:/workspace/scripts/run_fuzz.sh:ro"
    )
    if [[ "$official_squirrel_db" == "sqlite" ]]; then
        docker_env_tokens+=(-e "SQLSIM_RUN_FUZZ_CWD=$official_squirrel_mutator_dir/squirrel/data/fuzz_root/init_lib")
    fi
fi
needs_virtuoso_single_select_mount=0
if [[ "$dbms" == "virtuoso" && $uses_single_select_mode -eq 1 ]]; then
    needs_virtuoso_single_select_mount=1
fi

if [[ $needs_virtuoso_single_select_mount -eq 1 ]]; then
    virtuoso_single_select_root="$REPO_ROOT/bld_virtuoso_single_select"
    converter_path="$virtuoso_single_select_root/custom_mutator/libsingle_select_converter.so"
    projection_trimmer_path="$virtuoso_single_select_root/custom_mutator/libsingle_select_projection_trimmer.so"
    libsqlsim_path="$virtuoso_single_select_root/libsqlsim.so"
    autodriver_path="$virtuoso_single_select_root/autodriver_odbc_v5_aflpp"

    [[ -f "$converter_path" ]] || fail "Virtuoso single-select mutator not built: $converter_path"
    [[ -f "$projection_trimmer_path" ]] || fail "Virtuoso single-select trimmer not built: $projection_trimmer_path"
    [[ -f "$libsqlsim_path" ]] || fail "Virtuoso single-select SQL library missing: $libsqlsim_path"
    [[ -x "$autodriver_path" ]] || fail "Virtuoso single-select autotriver missing: $autodriver_path"

    docker_env_tokens+=(
        -v "$converter_path:/workspace/bld_griffin/custom_mutator/libsingle_select_converter.so:ro"
        -v "$projection_trimmer_path:/workspace/bld_griffin/custom_mutator/libsingle_select_projection_trimmer.so:ro"
        -v "$libsqlsim_path:/workspace/bld_griffin/libsqlsim.so:ro"
        -v "$libsqlsim_path:/workspace/bld_griffin_dynamic/libsqlsim.so:ro"
        -v "$autodriver_path:/workspace/bld_griffin/autodriver_odbc_v5_aflpp:ro"
    )
fi

for volume_spec in "${resolved_volume_specs[@]}"; do
    docker_env_tokens+=(-v "$volume_spec")
done
for assignment in "${extra_env_assignments[@]}"; do
    docker_env_tokens+=(-e "$assignment")
done

printf -v docker_params '%q ' "${docker_env_tokens[@]}"
docker_params="${docker_params% }"

runner_cmd=(bash "$RUNNER" --dbms "$dbms" --image "$image" --rndname "$run_name" --docker_params "$docker_params" --yes)
for seed_dir in "${abs_seed_dirs[@]}"; do
    runner_cmd+=(--input "$seed_dir")
done
if [[ $cmin -eq 1 ]]; then
    runner_cmd+=(--cmin)
fi

echo "DBMS: $dbms"
echo "Image: $image"
echo "Build script: $build_file"
echo "Run name: $run_name"
echo "Container name: $container_name"
echo "Seed directories:"
for seed_dir in "${abs_seed_dirs[@]}"; do
    echo "  $seed_dir"
done
echo "Mutators:"
for mutator_label in "${resolved_mutator_labels[@]}"; do
    echo "  $mutator_label"
done
echo "DSN target: $dsn_target"
echo "CMIN: $([[ $cmin -eq 1 ]] && echo yes || echo no)"
if [[ -n "$official_squirrel_db" ]]; then
    echo "Official raw Squirrel: enabled ($official_squirrel_db)"
    echo "Official raw Squirrel mutator dir: $official_squirrel_mutator_dir"
    echo "Mounted run_fuzz override: $container_run_fuzz_script"
else
    echo "Official raw Squirrel: disabled"
fi
echo "Extra read-only mounts:"
if [[ ${#resolved_volume_specs[@]} -eq 0 ]]; then
    echo "  (none)"
else
    for volume_spec in "${resolved_volume_specs[@]}"; do
        echo "  $volume_spec"
    done
fi
echo "Extra env:"
if [[ ${#extra_env_assignments[@]} -eq 0 ]]; then
    echo "  (none)"
else
    for assignment in "${extra_env_assignments[@]}"; do
        echo "  $assignment"
    done
fi
echo "Auto env:"
if [[ ${#auto_env_assignments[@]} -eq 0 ]]; then
    echo "  (none)"
else
    for assignment in "${auto_env_assignments[@]}"; do
        echo "  $assignment"
    done
fi
echo "Runner command:"
print_command "${runner_cmd[@]}"

if [[ $dry_run -eq 1 ]]; then
    exit 0
fi

if [[ $assume_yes -eq 0 ]]; then
    echo "Press Enter to continue or Ctrl-C to cancel."
    read -r
fi

"${runner_cmd[@]}"
