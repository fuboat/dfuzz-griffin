---
name: monitor-docker-container
description: Monitor a running dfuzz-griffin Docker container by name and report live `fuzzer_stats`, queue growth, selected environment variables, and per-sample process snapshots. Use when working in dfuzz-griffin and asked to watch a fuzzing container, compare front-end versus DB cost, inspect all processes in a multi-process DB such as PostgreSQL, or inspect a live campaign without changing container state.
---

# Monitor Docker Container

Use the bundled script to sample one running Docker container in a read-only way. It supports both filtered process views and all-process snapshots with per-`comm` aggregation.

## Workflow

1. Resolve the target container name.

If the user did not provide one, list likely Griffin containers first:

```bash
docker ps --format '{{.Names}}'
```

2. Run the monitor script with the container name.

```bash
skills/monitor-docker-container/scripts/monitor_docker_container.sh \
  --container griffin_mysql_official-squirrel-mysql-seeds-dsnForFuzzer-061013
```

3. Adjust sampling only when needed.

```bash
skills/monitor-docker-container/scripts/monitor_docker_container.sh \
  --container griffin_mysql_official-squirrel-mysql-seeds-dsnForFuzzer-061013 \
  --rounds 6 \
  --interval 5
```

4. Use all-process mode for multi-process DBMS containers such as PostgreSQL.

```bash
skills/monitor-docker-container/scripts/monitor_docker_container.sh \
  --container griffin_postgres_some_run \
  --proc-scope all \
  --top 20
```

5. Override paths or process filters only for non-standard containers.

```bash
skills/monitor-docker-container/scripts/monitor_docker_container.sh \
  --container some-container \
  --fuzzer-stats /workspace/fuzzing/fuzz_out_dir/default/fuzzer_stats \
  --queue-dir /workspace/fuzzing/fuzz_out_dir/default/queue \
  --proc-pattern 'afl-fuzz|autodriver_odbc|postgres|postmaster'
```

## Notes

- The script is read-only: it uses `docker inspect` and `docker exec` for `cat`, `find`, `awk`, and `ps`.
- Default sampling is `3` rounds with a `10` second interval.
- It prints container metadata, selected environment variables, per-round stats, per-`comm` CPU/RSS totals, a detailed process snapshot, and a start/end delta summary for `execs_done` and queue size.
- Use `--proc-scope all` when the DBMS runs multiple worker/helper processes and you do not want to guess process names first.
- `fuzzer_stats` can lag behind queue growth on live campaigns. Treat queue deltas as a second progress signal instead of assuming the stats file refreshes every sample.
- Use this skill for live container monitoring. If the task is to launch campaigns or inspect one mutator’s output offline, use the more specific skills for those workflows instead.
