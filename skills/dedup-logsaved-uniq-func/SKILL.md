---
name: dedup-logsaved-uniq-func
description: Deduplicate crash files under /workspace/logSaved in Griffin Docker containers by #0 top-frame function and delete duplicate entries. Use when logSaved grows too large and you need to keep only one crash per uniq_func, for a specified container or for all matching containers.
---

# Dedup LogSaved Uniq Func

Use the bundled script to deduplicate `/workspace/logSaved` with the same `#0 -> uniq_func` parsing rule used by `inspect-fuzz-logsaved`.

## Workflow

1. Run dry-run on one container first.

```bash
skills/dedup-logsaved-uniq-func/scripts/dedup_logsaved_uniq_func.sh \
  --container griffin_mariadb_mut10x-sqsst-mariadb-180105 \
  --dry-run
```

2. Apply dedup to one container.

```bash
skills/dedup-logsaved-uniq-func/scripts/dedup_logsaved_uniq_func.sh \
  --container griffin_mariadb_mut10x-sqsst-mariadb-180105
```

3. Apply dedup to all `griffin_*` containers.

```bash
skills/dedup-logsaved-uniq-func/scripts/dedup_logsaved_uniq_func.sh --all
```

4. Restrict all-mode by pattern when needed.

```bash
skills/dedup-logsaved-uniq-func/scripts/dedup_logsaved_uniq_func.sh \
  --all \
  --pattern 'griffin_(mariadb|mysql)_.*'
```

5. Use custom logSaved path if a campaign stores logs elsewhere.

```bash
skills/dedup-logsaved-uniq-func/scripts/dedup_logsaved_uniq_func.sh \
  --container griffin_mariadb_mut10x-sqsst-mariadb-180105 \
  --logsaved-path /workspace/another-logSaved
```

## Dedup Rule

- Keep one file for each parsed top-frame `uniq_func`.
- Delete files with duplicate `uniq_func`.
- Delete files without a parseable `#0` top-frame function.

## Output Columns

- `status`: `DONE` / `LOGSAVED_NOT_FOUND` / `NOT_RUNNING` / `CONTAINER_NOT_FOUND`.
- `mode`: `DRY_RUN` or `APPLY`.
- `before_files`, `before_size`: counts before dedup.
- `after_files`, `after_size`: counts after dedup (`DRY_RUN` equals before values).
- `kept_unique_func`: number of unique top-frame functions kept.
- `removed_dup`: deleted files due to duplicate `uniq_func`.
- `removed_no_hash0`: deleted files without parseable `#0` top frame.
- `removed_total`: `removed_dup + removed_no_hash0`.

## Notes

- `APPLY` mode is destructive and deletes files in place.
- The script never starts/stops containers.
- Only running containers are modified; stopped containers are reported as `NOT_RUNNING`.
