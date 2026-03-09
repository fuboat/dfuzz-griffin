#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage:
  run_custom_mutator_tester.sh --mutator PATH --input PATH --output-dir DIR [--count N] [--seed N] [--tester PATH] [--build-dir DIR]

Required:
  --mutator PATH      Path to a compiled custom mutator .so
  --input PATH        Path to the input file to mutate
  --output-dir DIR    Directory where numbered outputs will be written

Optional:
  --count N           Number of mutation attempts to run (default: 20)
  --seed N            Seed passed to afl_custom_init (default: 0)
  --tester PATH       Explicit path to custom_mutator_tester
  --build-dir DIR     Build directory to search first for extensions/custom_mutator_tester
  -h, --help          Show this help
EOF
}

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
readonly repo_root

resolve_repo_relative() {
  local path="$1"
  if [[ "$path" = /* ]]; then
    printf '%s\n' "$path"
  else
    printf '%s\n' "$repo_root/$path"
  fi
}

die() {
  echo "$*" >&2
  exit 1
}

official_squirrel_db=""
official_squirrel_enabled=0
generated_squirrel_config=""
runner_cwd=""

mutator=""
input_file=""
output_dir=""
tester=""
build_dir=""
count=20
seed=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --mutator)
      mutator="${2:-}"
      shift 2
      ;;
    --input)
      input_file="${2:-}"
      shift 2
      ;;
    --output-dir)
      output_dir="${2:-}"
      shift 2
      ;;
    --count)
      count="${2:-}"
      shift 2
      ;;
    --seed)
      seed="${2:-}"
      shift 2
      ;;
    --tester)
      tester="${2:-}"
      shift 2
      ;;
    --build-dir)
      build_dir="${2:-}"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown argument: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

if [[ -z "$mutator" || -z "$input_file" || -z "$output_dir" ]]; then
  usage >&2
  exit 1
fi

if ! [[ "$count" =~ ^[0-9]+$ ]] || [[ "$count" -lt 1 ]]; then
  echo "--count must be a positive integer" >&2
  exit 1
fi

if ! [[ "$seed" =~ ^[0-9]+$ ]]; then
  echo "--seed must be a non-negative integer" >&2
  exit 1
fi

if [[ ! -f "$mutator" ]]; then
  echo "Mutator library not found: $mutator" >&2
  exit 1
fi

if [[ ! -f "$input_file" ]]; then
  echo "Input file not found: $input_file" >&2
  exit 1
fi

if [[ -n "$tester" ]]; then
  tester="$(resolve_repo_relative "$tester")"
  if [[ ! -x "$tester" ]]; then
    echo "Tester binary is not executable: $tester" >&2
    exit 1
  fi
else
  declare -a candidates=()
  if [[ -n "$build_dir" ]]; then
    candidates+=("$(resolve_repo_relative "$build_dir")/extensions/custom_mutator_tester")
  fi
  candidates+=(
    "$repo_root/verify_bld_griffin_dynamic/extensions/custom_mutator_tester"
    "$repo_root/bld_griffin_dynamic/extensions/custom_mutator_tester"
    "$repo_root/build/extensions/custom_mutator_tester"
  )

  for candidate in "${candidates[@]}"; do
    if [[ -x "$candidate" ]]; then
      tester="$candidate"
      break
    fi
  done

  if [[ -z "$tester" ]]; then
    cat >&2 <<EOF
custom_mutator_tester was not found in the usual build directories.
Build it with:

CC=clang-12 CXX=clang++-12 CFLAGS=-O2 CXXFLAGS=-O2 \\
cmake -S "$repo_root" -B "$repo_root/verify_bld_griffin_dynamic" -DBUILD_SHARED_LIBS=ON

cmake --build "$repo_root/verify_bld_griffin_dynamic" -j"\$(nproc)" --target custom_mutator_tester
EOF
    exit 1
  fi
fi

mkdir -p "$output_dir"

if find "$output_dir" -mindepth 1 -maxdepth 1 -print -quit | grep -q .; then
  echo "Warning: output directory is not empty: $output_dir" >&2
fi

mutator="$(realpath "$mutator")"
input_file="$(realpath "$input_file")"
output_dir="$(realpath "$output_dir")"
tester="$(realpath "$tester")"

detect_official_squirrel_db() {
  local so_path="$1"
  local so_name
  so_name="$(basename "$so_path")"

  if [[ "$so_path" != *"/squirrel_original/squirrel/"* ]]; then
    return 1
  fi

  case "$so_name" in
    libmysql_mutator.so)
      printf 'mysql\n'
      ;;
    libpostgresql_mutator.so)
      printf 'postgresql\n'
      ;;
    libsqlite_mutator.so)
      printf 'sqlite\n'
      ;;
    *)
      return 1
      ;;
  esac
}

write_official_squirrel_config_if_missing() {
  local db="$1"
  local config_path="$2"
  local squirrel_root="$repo_root/custom_mutator/squirrel_dependencies/squirrel_original/squirrel"
  local fuzz_root="$squirrel_root/data/fuzz_root"

  mkdir -p "$(dirname "$config_path")"
  [[ -f "$config_path" ]] && return 0

  case "$db" in
    mysql)
      [[ -d "$fuzz_root/mysql_init_lib" ]] || die "Missing official Squirrel init_lib: $fuzz_root/mysql_init_lib"
      [[ -f "$fuzz_root/global_data_lib_mysql" ]] || die "Missing official Squirrel data_lib: $fuzz_root/global_data_lib_mysql"
      cat >"$config_path" <<EOF
---
required: ["init_lib", "data_lib", "db", "passwd", "user_name", "host", "sock_path", "db_prefix", "startup_cmd"]
should_exist: ["init_lib", "data_lib"]
init_lib: $fuzz_root/mysql_init_lib
data_lib: $fuzz_root/global_data_lib_mysql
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
      [[ -d "$fuzz_root/pqsql_init_lib" ]] || die "Missing official Squirrel init_lib: $fuzz_root/pqsql_init_lib"
      [[ -f "$fuzz_root/global_data_lib_pqsql" ]] || die "Missing official Squirrel data_lib: $fuzz_root/global_data_lib_pqsql"
      cat >"$config_path" <<EOF
---
required: ["init_lib", "data_lib", "db", "passwd", "user_name", "host", "db_name", "startup_cmd"]
should_exist: ["init_lib", "data_lib"]
init_lib: $fuzz_root/pqsql_init_lib
data_lib: $fuzz_root/global_data_lib_pqsql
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
      [[ -d "$fuzz_root/init_lib" ]] || die "Missing official Squirrel init_lib: $fuzz_root/init_lib"
      [[ -f "$fuzz_root/pragma" ]] || die "Missing official Squirrel pragma file: $fuzz_root/pragma"
      cat >"$config_path" <<EOF
---
required: ["init_lib", "pragma"]
should_exist: ["init_lib", "pragma"]
init_lib: $fuzz_root/init_lib
pragma: $fuzz_root/pragma
db: sqlite
EOF
      ;;
    *)
      die "Unsupported official Squirrel db: $db"
      ;;
  esac
}

if detected_db="$(detect_official_squirrel_db "$mutator")"; then
  official_squirrel_db="$detected_db"
  official_squirrel_enabled=1

  if [[ -z "${SQUIRREL_CONFIG:-}" ]]; then
    repo_id="$(printf '%s\n' "$repo_root" | cksum | awk '{print $1}')"
    generated_squirrel_config="${TMPDIR:-/tmp}/dfuzz-griffin-official-squirrel/$repo_id/$official_squirrel_db/config.yml"
    write_official_squirrel_config_if_missing "$official_squirrel_db" "$generated_squirrel_config"
    export SQUIRREL_CONFIG="$generated_squirrel_config"
  fi

  if [[ "$official_squirrel_db" == "sqlite" ]]; then
    runner_cwd="$repo_root/custom_mutator/squirrel_dependencies/squirrel_original/squirrel/data/fuzz_root/init_lib"
    [[ -d "$runner_cwd" ]] || die "Missing official Squirrel SQLite init directory: $runner_cwd"
  fi
fi

echo "Tester:  $tester"
echo "Mutator: $mutator"
echo "Input:   $input_file"
echo "Output:  $output_dir"
echo "Count:   $count"
echo "Seed:    $seed"

if [[ "$official_squirrel_enabled" -eq 1 ]]; then
  echo "Official Squirrel compatibility: enabled ($official_squirrel_db)"
  if [[ -n "$generated_squirrel_config" ]]; then
    echo "Generated SQUIRREL_CONFIG: $generated_squirrel_config"
  elif [[ -n "${SQUIRREL_CONFIG:-}" ]]; then
    echo "Using caller SQUIRREL_CONFIG: $SQUIRREL_CONFIG"
  fi
  if [[ -n "$runner_cwd" ]]; then
    echo "Runner cwd: $runner_cwd"
  fi
fi

declare -a runner_env=()
runner_env+=("SQLSIM_TEST_MUTATOR=$mutator")
runner_env+=("SQLSIM_TEST_MUTATOR_SEED=$seed")
if [[ -n "${SQUIRREL_CONFIG:-}" ]]; then
  runner_env+=("SQUIRREL_CONFIG=$SQUIRREL_CONFIG")
fi
if [[ "$official_squirrel_db" == "sqlite" ]]; then
  runner_env+=("SQLSIM_SKIP_DEINIT=1")
fi

if [[ -n "$runner_cwd" ]]; then
  (
    cd "$runner_cwd"
    env "${runner_env[@]}" "$tester" "$count" "$input_file" "$output_dir"
  )
else
  env "${runner_env[@]}" "$tester" "$count" "$input_file" "$output_dir"
fi

generated_count="$(find "$output_dir" -maxdepth 1 -type f | wc -l | tr -d ' ')"
echo "Generated $generated_count file(s)."
find "$output_dir" -maxdepth 1 -type f | sort | sed -n '1,10p'
