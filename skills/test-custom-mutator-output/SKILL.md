---
name: test-custom-mutator-output
description: Test a compiled AFL custom mutator shared library with this repository's custom_mutator_tester and inspect the mutated outputs for a specific input file. Use when working in dfuzz-griffin and asked to check mutation results, generate sample outputs from a mutator .so, compare output quality across mutators, or verify that afl_custom_fuzz and afl_custom_post_process behave correctly for one seed file.
---

# Test Custom Mutator Output

## Overview

Run `custom_mutator_tester` against one compiled custom mutator `.so` and one input file, then inspect the numbered output files it writes.
Use the bundled script for path resolution and repeatable execution instead of rebuilding the command by hand.
The wrapper now auto-configures official raw Squirrel mutators from `squirrel_original/squirrel/lib*_mutator.so`.

## Workflow

1. Resolve the mutator library path.
Use one of the compiled `.so` files from the current repository, typically under:

- `verify_bld_griffin_dynamic/custom_mutator/*.so`
- `verify_bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_*.so`
- `verify_bld_griffin_dynamic/custom_mutator/squirrel_dependencies/squirrel_original/squirrel/lib*_mutator.so`

2. Resolve the tester binary.
Prefer an existing compiled binary in one of these locations:

- `verify_bld_griffin_dynamic/extensions/custom_mutator_tester`
- `bld_griffin_dynamic/extensions/custom_mutator_tester`
- `build/extensions/custom_mutator_tester`

If none exists, build only this target:

```bash
CC=clang-12 CXX=clang++-12 CFLAGS=-O2 CXXFLAGS=-O2 \
cmake -S . -B verify_bld_griffin_dynamic -DBUILD_SHARED_LIBS=ON

cmake --build verify_bld_griffin_dynamic -j"$(nproc)" --target custom_mutator_tester
```

3. Run the bundled wrapper script.

```bash
skills/test-custom-mutator-output/scripts/run_custom_mutator_tester.sh \
  --mutator verify_bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_sqlite.so \
  --input /tmp/input.sql \
  --output-dir /tmp/mutator-out \
  --count 20
```

The script sets `SQLSIM_TEST_MUTATOR`, locates `custom_mutator_tester`, runs it, and prints the generated file count.
For official raw Squirrel mutators, it also:

- reuses `SQUIRREL_CONFIG` if you already set one
- otherwise generates an absolute-path config in `/tmp`
- switches the working directory for SQLite raw Squirrel so its relative init-lib reads work
- skips `afl_custom_deinit` for SQLite raw Squirrel because its upstream teardown path is unstable in this repo

4. Inspect the outputs.
Use normal shell tools after the run:

```bash
find /tmp/mutator-out -maxdepth 1 -type f | sort
sed -n '1,120p' /tmp/mutator-out/000000
diff -u /tmp/input.sql /tmp/mutator-out/000000
```

## Notes

- `custom_mutator_tester` is the right tool when you want raw mutator output from the AFL custom mutator API.
- `custom_mutator_tester` calls `afl_custom_init`, optional `afl_custom_fuzz_count`, `afl_custom_fuzz`, optional `afl_custom_post_process`, and optional `afl_custom_deinit`.
- When a mutator implements `afl_custom_fuzz_count`, `--count` is treated as an upper bound on saved outputs rather than a forced call count.
- If the task is Squirrel-specific validation or parser normalization rather than raw AFL mutator output, use `tester_sqlite`, `tester_mysql`, or `tester_postgres` instead of this skill.
- Prefer a fresh output directory per run so stale numbered files do not confuse result inspection.
