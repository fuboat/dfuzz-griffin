#!/bin/bash

source /workspace/scripts/base_env.sh
source /workspace/scripts/env.sh

write_official_squirrel_config_if_needed() {
    [[ -n "${SQLSIM_OFFICIAL_SQUIRREL_DB:-}" ]] || return 0
    [[ -n "${SQLSIM_OFFICIAL_SQUIRREL_MUTATOR_DIR:-}" ]] || {
        echo "SQLSIM_OFFICIAL_SQUIRREL_DB is set but SQLSIM_OFFICIAL_SQUIRREL_MUTATOR_DIR is missing." >&2
        exit 1
    }

    if [[ -n "${SQUIRREL_CONFIG:-}" ]]; then
        echo "Using caller-provided SQUIRREL_CONFIG: $SQUIRREL_CONFIG"
        return 0
    fi

    local data_root="$SQLSIM_OFFICIAL_SQUIRREL_MUTATOR_DIR/squirrel/data/fuzz_root"
    local config_dir="/tmp/dfuzz-griffin-official-squirrel"
    local config_path=""

    mkdir -p "$config_dir"

    case "$SQLSIM_OFFICIAL_SQUIRREL_DB" in
    mysql)
        config_path="$config_dir/config_mysql.yml"
        cat >"$config_path" <<EOF
---
required: ["init_lib", "data_lib", "db", "passwd", "user_name", "host", "sock_path", "db_prefix", "startup_cmd"]
should_exist: ["init_lib", "data_lib"]
init_lib: $data_root/mysql_init_lib
data_lib: $data_root/global_data_lib_mysql
db: mysql
passwd: ''
user_name: root
host: localhost
sock_path: /tmp/mysql.sock
db_prefix: test
startup_cmd: "dummy &"
EOF
        ;;
    postgresql)
        config_path="$config_dir/config_postgresql.yml"
        cat >"$config_path" <<EOF
---
required: ["init_lib", "data_lib", "db", "passwd", "user_name", "host", "db_name", "startup_cmd"]
should_exist: ["init_lib", "data_lib"]
init_lib: $data_root/pqsql_init_lib
data_lib: $data_root/global_data_lib_pqsql
db: postgresql
passwd: ''
user_name: dummy
db_name: postgres
host: localhost
port: 5432
startup_cmd: "dummy &"
EOF
        ;;
    sqlite)
        config_path="$config_dir/config_sqlite.yml"
        cat >"$config_path" <<EOF
---
required: ["init_lib", "pragma"]
should_exist: ["init_lib", "pragma"]
init_lib: $data_root/init_lib
pragma: $data_root/pragma
db: sqlite
EOF
        ;;
    *)
        echo "Unsupported SQLSIM_OFFICIAL_SQUIRREL_DB: $SQLSIM_OFFICIAL_SQUIRREL_DB" >&2
        exit 1
        ;;
    esac

    export SQUIRREL_CONFIG="$config_path"
    echo "Generated official raw Squirrel config: $SQUIRREL_CONFIG"
}

# AFL_AUTORESUME=1 SQLSIM_POSTGRES_URI=postgres://postgres:mysecretpassword@172.17.0.1:5432/postgres

export AFL_CUSTOM_MUTATOR_LIBRARY=${AFL_CUSTOM_MUTATOR_LIBRARY:-/workspace/bld_griffin/custom_mutator/libmerge_odbc_ver_dynamic.so}
export AFL_DISABLE_TRIM=1
export AFL_CUSTOM_MUTATOR_ONLY=1
export SQLSIM_DSN_NAME=dsnForMutator
export AFL_CRASH_EXITCODE=88
export SQLSIM_TIMEOUT_MS=${SQLSIM_TIMEOUT_MS:-1000}
export AFL_FAST_CAL=1
export AFL_MAP_SIZE=8388608
export SQLSIM_FUZZ_DSN_TARGET=${SQLSIM_FUZZ_DSN_TARGET:-dsnForFuzzer}

write_official_squirrel_config_if_needed

if [[ -z "$NO_AFL_SHUFFLE_QUEUE" ]]
then
    export AFL_SHUFFLE_QUEUE=1
fi

export AFL_NO_AFFINITY=1
if [[ -z "$SQLSIM_AFL_MASTER_SLAVE_SETTING" ]]
then
    export SQLSIM_AFL_MASTER_SLAVE_SETTING="-M default"
fi

if [[ -n "${SQLSIM_RUN_FUZZ_CWD:-}" ]]; then
    if [[ ! -d "$SQLSIM_RUN_FUZZ_CWD" ]]; then
        echo "SQLSIM_RUN_FUZZ_CWD does not exist: $SQLSIM_RUN_FUZZ_CWD" >&2
        exit 1
    fi
    echo "Changing run_fuzz cwd to: $SQLSIM_RUN_FUZZ_CWD"
    cd "$SQLSIM_RUN_FUZZ_CWD"
fi

$GRIFFIN_AFLPP_PATH/afl-fuzz \
-i $GRIFFIN_INPUT_PATH \
-o $GRIFFIN_OUTPUT_PATH \
-t 100000 \
$SQLSIM_AFL_MASTER_SLAVE_SETTING \
-- /workspace/bld_griffin/autodriver_odbc_v5_aflpp "$SQLSIM_FUZZ_DSN_TARGET"
