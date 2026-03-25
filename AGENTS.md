# Repository Guidelines

## Project Structure & Module Organization
Core library code lives in `src/` with public headers in `include/`. Driver binaries are under `autodriver_odbc/`. Small validation and utility executables are built from `extensions/` (for example `test_trimmer` and `custom_mutator_tester`). AFL++ custom mutators and reset plugins live in `custom_mutator/`. Environment-specific assets, database images, and experiment setups are stored in `docker/`, while helper scripts live in `scripts/` and longer notes live in `docs/`. Treat `aflpp_dependencies/` and vendored subtrees as third-party code unless a task explicitly targets them.

## Build, Test, and Development Commands
Configure a local build with `cmake -S . -B build -DCMAKE_BUILD_TYPE=Debug`. Build everything with `cmake --build build -j$(nproc)`. Build only common validation targets with `cmake --build build --target autodriver_odbc_v2 custom_mutator_tester test_trimmer`. Use `bash scripts/run_in_host_example.sh` for a host-side AFL++ run against a prepared PostgreSQL target. Use `bash scripts/test.sh` only on a Docker host that already has the `griffin_postgres` image; it starts multiple containers and writes to `/dev/shm`. For the vendored official Squirrel tree under `custom_mutator/squirrel_dependencies/squirrel_original/squirrel`, use the checked-in `AFLplusplus` and `third_party/abseil-cpp` content as-is; do not recursively initialize nested submodules there for normal Griffin builds or mutator analysis.

## Coding Style & Naming Conventions
This repository uses C++20 via CMake. Follow the surrounding style instead of reformatting unrelated code: most first-party C++ files use 2-space indentation, lower_snake_case filenames, and free functions with descriptive names such as `trim_via_afl_coverage.cpp`. Keep includes explicit and add new source files one-by-one in `CMakeLists.txt`; the top-level build file explicitly discourages broad globs. There is no enforced root formatter, so keep edits narrow and consistent.

## Testing Guidelines
There is no first-party top-level `ctest` suite wired in. Validate changes by building the affected extension or mutator target and running the closest executable directly from `build/`. Prefer focused checks such as `./build/extensions/test_trimmer` or `./build/extensions/custom_mutator_tester` before heavier Docker runs. For database-specific changes, record the DSN or URI used and note any required environment variables such as `SQLSIM_POSTGRES_URI` or `AFL_CUSTOM_MUTATOR_LIBRARY`.

## Commit & Pull Request Guidelines
Recent commits use short, imperative summaries, often in Chinese, for example `修复 mutator 中的 bug` or `Refactor jemalloc external project configuration...`. Keep the subject concise, state the changed subsystem, and avoid noisy formatting-only commits. Pull requests should describe the target database or mutator path affected, list the exact build/test commands run, link related issues, and include logs or reproducer snippets when behavior changes are hard to review from diff alone.
