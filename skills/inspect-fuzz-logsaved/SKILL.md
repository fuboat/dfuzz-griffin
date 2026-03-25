---
name: inspect-fuzz-logsaved
description: Inspect and compare dfuzz-griffin fuzzing containers in table form, including running and stopped containers, campaign health from fuzzer_stats, and crash-stack signals from /workspace/logSaved. Use when asked to compare multiple campaigns, check coverage/perf/crash signals side-by-side, or summarize logSaved #0 totals and unique top-frame functions.
---

# Inspect Fuzz LogSaved

Use the bundled script to produce a comparison table across one or many Griffin containers.

## Workflow

1. Run with explicit containers for direct A/B comparison.

```bash
skills/inspect-fuzz-logsaved/scripts/report_fuzz_logsaved.sh \
  --container griffin_mariadb_official-squirrel-mysql-single-select-projtrim-fixed-175147 \
  --container griffin_mariadb_official-squirrel-mysql-single-select-notrim-fixed-175135
```

2. Run with `--all` to include all `griffin_*` containers from `docker ps -a` (including stopped ones).

```bash
skills/inspect-fuzz-logsaved/scripts/report_fuzz_logsaved.sh --all
```

3. Filter by name pattern when needed.

```bash
skills/inspect-fuzz-logsaved/scripts/report_fuzz_logsaved.sh \
  --pattern 'single-select-(projtrim|notrim)'
```

4. Append top `#0` functions per running container when needed.

```bash
skills/inspect-fuzz-logsaved/scripts/report_fuzz_logsaved.sh --all --detail --top 20
```

## Output Columns

- `status`: `RUNNING` / `NOT_RUNNING` / `CONTAINER_NOT_FOUND`.
- `edges_found`, `execs_done`, `execs_per_sec`, `corpus_count`: fuzz progress and throughput.
- `saved_crashes`, `crash_files`: AFL counters and crash files in `crashes/`.
- `logSaved`: `EXISTS` or `NOT_CREATED`.
- `logSaved_files`: total files under `/workspace/logSaved`.
- `hash0_total`: count of `#0` lines in `/workspace/logSaved`.
- `hash0_unique_func`: deduplicated `#0` top-frame functions.

## Notes

- The script is read-only; it does not start or stop fuzzing.
- `hash0_unique_func` measures diversity of crash top frames, not crash count.
- Use `$run-campaign` to launch campaigns; use this skill to compare/inspect campaigns.
