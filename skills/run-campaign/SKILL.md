---
name: run-campaign
description: Launch or dry-run a dfuzz-griffin fuzz campaign through scripts/run_campaign.sh, including DBMS selection, seed directories, mutator aliases, DSN selection, cmin, extra env vars, and extra read-only volume mounts. Use when working in dfuzz-griffin and asked to start, preview, or validate a campaign command.
---

# Run Campaign

Use `scripts/run_campaign.sh` to validate inputs and delegate fuzzing to the standard Docker runner.

## Workflow

1. Resolve campaign inputs.

- Required: `--dbms` and at least one `--seed-dir`
- Optional: `--mutator`, `--dsn-target`, `--run-name`, `--cmin`, `-e/--env KEY=VALUE`, `-v/--volume HOST_PATH:CONTAINER_PATH:ro`
- If no mutator is provided, the script defaults to `griffin`

2. Inspect supported values when needed.

```bash
bash scripts/run_campaign.sh --list-dbms
bash scripts/run_campaign.sh --list-mutators
bash scripts/run_campaign.sh --list-dsns postgres
```

3. Prefer a dry run first when parameters are still being confirmed.

```bash
bash scripts/run_campaign.sh \
  --dbms postgres \
  --seed-dir docker/metadata_collector/input-set_with_zero/postgres \
  --mutator griffin \
  --dry-run
```

4. Launch once parameters are settled.

```bash
bash scripts/run_campaign.sh \
  --dbms postgres \
  --seed-dir docker/metadata_collector/input-set_with_zero/postgres \
  --mutator griffin \
  --yes
```

5. Add mutator chains, DSN selection, and optional env/mount overrides when needed.

```bash
bash scripts/run_campaign.sh \
  --dbms mysql \
  --seed-dir bld_griffin_dynamic/custom_mutator/squirrel_dependencies/squirrel_original/squirrel/squirrel/data/fuzz_root/mysql_input \
  --mutator official-squirrel-mysql \
  --mutator single-select \
  --mutator single-select-projection-trimmer \
  --dsn-target dsnForFuzzerSelectOnly \
  -e SQLSIM_SINGLE_SELECT_DIALECT=mysql \
  -e SQUIRREL_DISABLE_MERGE=1 \
  -v /tmp/sql-artifacts:/workspace/tmp/sql-artifacts:ro \
  --yes
```

## Standard Squirrel + Single-Select Presets

Use these three presets as the default experiment set for
`official-squirrel + single-select`:

- Mode 1 (`baseline`): official/raw Squirrel seeds + `official-squirrel-*`
- Mode 2 (`ablation`): Mode 1 + `single-select` + `dsnForFuzzerSelectOnly`
- Mode 3 (`full`): Mode 2 + `single-select-projection-trimmer`

DBMS mapping for official seeds, official mutator, and dialect:

| DBMS | `--seed-dir` | Official mutator alias | `SQLSIM_SINGLE_SELECT_DIALECT` |
| --- | --- | --- | --- |
| mysql | `bld_griffin_dynamic/custom_mutator/squirrel_dependencies/squirrel_original/squirrel/squirrel/data/fuzz_root/mysql_input` | `official-squirrel-mysql` | `mysql` |
| postgres | `bld_griffin_dynamic/custom_mutator/squirrel_dependencies/squirrel_original/squirrel/squirrel/data/fuzz_root/pqsql_input` | `official-squirrel-postgres` | `postgresql` |
| sqlite | `bld_griffin_dynamic/custom_mutator/squirrel_dependencies/squirrel_original/squirrel/squirrel/data/fuzz_root/input` | `official-squirrel-sqlite` | `standard` |

Mode 1 (`baseline`) template:

```bash
bash scripts/run_campaign.sh \
  --dbms <mysql|postgres|sqlite> \
  --seed-dir <dbms_specific_official_seed_dir> \
  --mutator <dbms_specific_official_mutator> \
  --yes
```

Mode 2 (`ablation`) template:

```bash
bash scripts/run_campaign.sh \
  --dbms <mysql|postgres|sqlite> \
  --seed-dir <dbms_specific_official_seed_dir> \
  --mutator <dbms_specific_official_mutator> \
  --mutator single-select \
  --dsn-target dsnForFuzzerSelectOnly \
  -e SQLSIM_SINGLE_SELECT_DIALECT=<mysql|postgresql|standard> \
  --yes
```

Mode 3 (`full`) template:

```bash
bash scripts/run_campaign.sh \
  --dbms <mysql|postgres|sqlite> \
  --seed-dir <dbms_specific_official_seed_dir> \
  --mutator <dbms_specific_official_mutator> \
  --mutator single-select \
  --mutator single-select-projection-trimmer \
  --dsn-target dsnForFuzzerSelectOnly \
  -e SQLSIM_SINGLE_SELECT_DIALECT=<mysql|postgresql|standard> \
  --yes
```

## Container Naming Convention

Use a fixed `--run-name` format so experiment metadata is visible from the
container name.

Container names are produced by `run_campaign.sh` as:

`griffin_<dbms>_<run-name>`

Team default `run-name` format for the standard Squirrel + single-select set:

`sqsst-osqseed-<mode>-<dsn>-<dialect>-<ts>`

Field definitions:

- `sqsst`: experiment family (`squirrel + single-select` standard track)
- `osqseed`: official/raw Squirrel initial seed corpus
- `<mode>`: `bsl` (baseline), `abl` (ablation), `full` (full mode)
- `<dsn>`: `fuzz` (maps to `dsnForFuzzer`), `sel` (maps to `dsnForFuzzerSelectOnly`)
- `<dialect>`: `my` (mysql), `pg` (postgresql), `std` (standard/sqlite)
- `<ts>`: UTC timestamp, recommend `%m%d%H%M`

Recommended mapping for the three standard modes:

- Mode 1 baseline: `sqsst-osqseed-bsl-fuzz-<dialect>-<ts>`
- Mode 2 ablation: `sqsst-osqseed-abl-sel-<dialect>-<ts>`
- Mode 3 full: `sqsst-osqseed-full-sel-<dialect>-<ts>`

Examples:

- MySQL full:
- `--run-name sqsst-osqseed-full-sel-my-03140930`
- Final container name: `griffin_mysql_sqsst-osqseed-full-sel-my-03140930`
- PostgreSQL ablation:
- `--run-name sqsst-osqseed-abl-sel-pg-03140930`
- Final container name: `griffin_postgres_sqsst-osqseed-abl-sel-pg-03140930`
- SQLite baseline:
- `--run-name sqsst-osqseed-bsl-fuzz-std-03140930`
- Final container name: `griffin_sqlite_sqsst-osqseed-bsl-fuzz-std-03140930`

## Notes

- The script validates DBMS name, DSN section, seed directories, mutator aliases, Docker daemon availability, and image presence before starting.
- If the image does not exist, the script prints the DBMS-specific build script path and exits.
- Built-in mutator aliases include `griffin`, `single-select`, `sqlsim-trimmer`, `single-select-projection-trimmer`, `wait-for-shmid`, `print-shmid`, `official-squirrel-mysql`, `official-squirrel-sqlite`, `official-squirrel-postgres`, `squirrel-mysql`, `squirrel-sqlite`, and `squirrel-postgres`.
- Official/raw Squirrel initial seeds live in the built host tree under `bld_griffin_dynamic/custom_mutator/squirrel_dependencies/squirrel_original/squirrel/squirrel/data/fuzz_root/`.
- Use these host seed directories with `--seed-dir` when you want the original Squirrel corpus: MySQL uses `.../mysql_input`, PostgreSQL uses `.../pqsql_input`, and SQLite uses `.../input`.
- Treat the three standard presets above as:
- baseline = Mode 1
- ablation = Mode 2
- full = Mode 3
- DBMS-specific dialect defaults for the standard presets:
- mysql -> `SQLSIM_SINGLE_SELECT_DIALECT=mysql`
- postgres -> `SQLSIM_SINGLE_SELECT_DIALECT=postgresql`
- sqlite -> `SQLSIM_SINGLE_SELECT_DIALECT=standard`
- Do not confuse those seed directories with the official Squirrel support files inside the image. `run_campaign.sh` validates and wires the corresponding `*_init_lib` and `global_data_lib_*` files automatically when you pick an `official-squirrel-*` mutator.
- `-e/--env` cannot override `AFL_CUSTOM_MUTATOR_LIBRARY` or `SQLSIM_FUZZ_DSN_TARGET`; the script manages those.
- `-v/--volume` only accepts read-only mounts in `HOST_PATH:CONTAINER_PATH:ro` format, and the host path must exist and be readable.
- If mutator chain includes `single-select` or `single-select-projection-trimmer`, you must pass `-e SQLSIM_SINGLE_SELECT_DIALECT=<mysql|postgresql|standard>`. The script exits with an error if missing.
- When mutator chain includes `single-select-projection-trimmer`, the script auto-injects defaults unless explicitly set via `-e/--env`:
- `SQLSIM_TRIM_DSN_NAME=<--dsn-target>`
- `SQLSIM_TRIM_SKIP_INIT_FILE=1`
- `SQLSIM_TRIM_AFL_SHM_SIZE` is deprecated and should not be set; the trimmer derives the real AFL bitmap size from `__AFL_SHM_ID`.
- `SQLSIM_SQLGLOT_DIALECT` defaults to the value of `SQLSIM_SINGLE_SELECT_DIALECT` unless explicitly set.
- Custom mutators must be absolute container paths ending in `.so`.
- Use this skill for campaign orchestration. Use specialized skills for mutator output inspection or single-select execution validation.
