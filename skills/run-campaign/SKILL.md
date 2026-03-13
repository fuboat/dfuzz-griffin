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
  --seed-dir /tmp/seeds \
  --mutator official-squirrel-mysql \
  --mutator single-select \
  --mutator single-select-projection-trimmer \
  --dsn-target dsnForFuzzerSelectOnly \
  -e SQLSIM_SINGLE_SELECT_DIALECT=mysql \
  -e SQUIRREL_DISABLE_MERGE=1 \
  -v /tmp/sql-artifacts:/workspace/tmp/sql-artifacts:ro \
  --yes
```

## Notes

- The script validates DBMS name, DSN section, seed directories, mutator aliases, Docker daemon availability, and image presence before starting.
- If the image does not exist, the script prints the DBMS-specific build script path and exits.
- Built-in mutator aliases include `griffin`, `single-select`, `sqlsim-trimmer`, `single-select-projection-trimmer`, `wait-for-shmid`, `print-shmid`, `official-squirrel-mysql`, `official-squirrel-sqlite`, `official-squirrel-postgres`, `squirrel-mysql`, `squirrel-sqlite`, and `squirrel-postgres`.
- `-e/--env` cannot override `AFL_CUSTOM_MUTATOR_LIBRARY` or `SQLSIM_FUZZ_DSN_TARGET`; the script manages those.
- `-v/--volume` only accepts read-only mounts in `HOST_PATH:CONTAINER_PATH:ro` format, and the host path must exist and be readable.
- If mutator chain includes `single-select` or `single-select-projection-trimmer`, you must pass `-e SQLSIM_SINGLE_SELECT_DIALECT=<mysql|postgresql|standard>`. The script exits with an error if missing.
- When mutator chain includes `single-select-projection-trimmer`, the script auto-injects defaults unless explicitly set via `-e/--env`:
- `SQLSIM_TRIM_DSN_NAME=<--dsn-target>`
- `SQLSIM_TRIM_AFL_SHM_SIZE=8388608`
- `SQLSIM_TRIM_SKIP_INIT_FILE=1`
- `SQLSIM_SQLGLOT_DIALECT` defaults to the value of `SQLSIM_SINGLE_SELECT_DIALECT` unless explicitly set.
- Custom mutators must be absolute container paths ending in `.so`.
- Use this skill for campaign orchestration. Use specialized skills for mutator output inspection or single-select execution validation.
