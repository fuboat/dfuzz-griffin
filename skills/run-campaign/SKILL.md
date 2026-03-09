---
name: run-campaign
description: Launch or dry-run a dfuzz-griffin fuzz campaign through scripts/run_campaign.sh, including DBMS selection, seed directories, mutator aliases, DSN selection, optional cmin, and extra docker environment variables. Use when working in dfuzz-griffin and asked to start, preview, or validate a campaign command.
---

# Run Campaign

Use the repository script `scripts/run_campaign.sh` to validate inputs and delegate a fuzzing run to the standard Docker runner.

## Workflow

1. Resolve the campaign inputs.

- Required: `--dbms` and at least one `--seed-dir`
- Optional: `--mutator`, `--dsn-target`, `--run-name`, `--cmin`, `--env KEY=VALUE`
- If the user did not specify a mutator, the script defaults to `griffin`

2. Inspect supported values when needed.

```bash
bash scripts/run_campaign.sh --list-dbms
bash scripts/run_campaign.sh --list-mutators
bash scripts/run_campaign.sh --list-dsns postgres
```

3. Prefer a dry run first when parameters are still being confirmed or when you want the exact delegated runner command.

```bash
bash scripts/run_campaign.sh \
  --dbms postgres \
  --seed-dir docker/metadata_collector/input-set_with_zero/postgres \
  --mutator griffin \
  --dry-run
```

4. Launch the campaign once the parameters are settled.

```bash
bash scripts/run_campaign.sh \
  --dbms postgres \
  --seed-dir docker/metadata_collector/input-set_with_zero/postgres \
  --mutator griffin \
  --yes
```

5. Add extra mutators, DSN selection, cmin, or environment variables only when the task requires them.

```bash
bash scripts/run_campaign.sh \
  --dbms mysql \
  --seed-dir /tmp/seeds \
  --mutator griffin \
  --mutator single-select \
  --dsn-target dsnForFuzzerSelectOnly \
  --cmin \
  --env SQUIRREL_DISABLE_MERGE=1 \
  --yes
```

## Notes

- The script validates the DBMS name, DSN section, seed directories, mutator aliases, Docker daemon availability, and image presence before starting the run.
- If the image does not exist, the script prints the DBMS-specific build script path and exits.
- Built-in mutator aliases include `griffin`, `single-select`, `sqlsim-trimmer`, `wait-for-shmid`, `print-shmid`, `squirrel-mysql`, `squirrel-sqlite`, and `squirrel-postgres`.
- `--env` is for extra container environment variables. Do not use it to override `AFL_CUSTOM_MUTATOR_LIBRARY` or `SQLSIM_FUZZ_DSN_TARGET`; the script manages those itself.
- Custom mutators must be absolute container paths ending in `.so`.
- Use this skill for campaign orchestration. If the task is to inspect mutator output or execute converted single-select cases, use the more specific skills for those workflows instead.
