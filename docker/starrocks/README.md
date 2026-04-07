# StarRocks D-Line (Official Binary + QEMU)

This directory tracks the reproducible StarRocks experiment path for:

- StarRocks runtime assembled from official docker images (`starrocks/fe-ubuntu` + `starrocks/be-ubuntu`) into `/workspace/starrocks/StarRocks-<version>-ubuntu-amd64`
- `afl-qemu-trace` BE takeover
- standard Griffin `start_all.sh` fuzzing with coverage evidence

Build Griffin StarRocks image (default `2.5.21`):

```bash
bash docker/starrocks/build.sh
```

Canonical commands for the validated path:

```bash
bash docker/starrocks/build.sh
bash docker/starrocks/scripts/run_standard_qemu_fuzz_smoke.sh
```

If you need periodic confidence checks, use:

```bash
bash docker/starrocks/scripts/watch_starrocks_qemu_evidence.sh
```

That watcher now defaults to the same standard smoke script above. If you are
not using one of these three commands, you are probably in a diagnostic path.

## Directory Roles

Files in this directory now fall into three buckets.

Standard-path required files:

- `docker/starrocks/Dockerfile`
  Final reproducible Griffin image. Includes official FE/BE package assembly,
  optional overlay injection, the checked-in seed, and `tini` as `PID 1`.
- `docker/starrocks/build.sh`
  Rebuild entrypoint for the final `griffin_starrocks` image.
- `docker/starrocks/seeds/seed0.sql`
  Minimal validated seed used by the standard path.
- `docker/starrocks/configs/odbc.ini`
  ODBC configuration used by the standard path.
- `docker/starrocks/configs/logrotate.conf`
  Log rotation configuration used by the standard path.
- `docker/starrocks/scripts/env.sh`
- `docker/starrocks/scripts/start_all.sh`
- `docker/starrocks/scripts/run_fuzz.sh`
- `docker/starrocks/scripts/reset_lv1_qemu_mode.sh`
- `docker/starrocks/scripts/reset_lv2_qemu_mode.sh`
  Griffin runtime scripts used when the standard `start_all.sh` fuzz flow runs
  inside the final image.
- `docker/starrocks/scripts/run_standard_qemu_fuzz_smoke.sh`
  One-shot host-side wrapper that recreates a container and verifies the
  validated standard `start_all.sh` + qemu path. It now also performs a
  short post-ready growth check by default, so success means both startup
  and continued AFL progress were observed.
- `docker/starrocks/scripts/watch_starrocks_qemu_evidence.sh`
  Repeated wrapper over the standard smoke path. Good for periodic confidence
  checks and summary logs.

Diagnostic / optional scripts:

- `docker/starrocks/scripts/run_official_bin_qemu_crash_smoke.sh`
  Direct FE/BE/qemu/showmap/crash-mode diagnostics. Not the standard fuzz path.
- `docker/starrocks/scripts/probe_official_docker_matrix.sh`
  Startup-screening matrix across official tags and repos.
- `docker/starrocks/scripts/probe_non_avx_candidates.sh`
  Convenience wrapper around the official tag matrix for non-AVX hunting.
- `docker/starrocks/scripts/probe_artifacts_release.sh`
  Artifact-oriented probing helper, not needed for the standard path.

Overlay support:

- `docker/starrocks/overlay/README.md`
  Documents how to inject a validated source-built `BE` into the final image.

If you already have a validated non-AVX / non-AVX2 `BE`, you can either place it
under `docker/starrocks/overlay/`, or point `STARROCKS_OVERLAY_DIR` at an
external host directory before building:

- `docker/starrocks/overlay/starrocks_be`
  Replaces `be/lib/starrocks_be` only.
- `docker/starrocks/overlay/be/...`
  Overlays arbitrary files into the extracted `be/` tree.

External directory usage works the same way:

- `$STARROCKS_OVERLAY_DIR/starrocks_be`
- `$STARROCKS_OVERLAY_DIR/be/...`

Then rebuild as usual:

```bash
bash docker/starrocks/build.sh
```

Example with an external source-built `BE` directory:

```bash
STARROCKS_OVERLAY_DIR=/tmp/starrocks_src_2516/starrocks-2.5.16-src/be/output/lib \
bash docker/starrocks/build.sh
```

Override FE/BE tags explicitly:

```bash
STARROCKS_FE_IMAGE=starrocks/fe-ubuntu:2.5.21 \
STARROCKS_BE_IMAGE=starrocks/be-ubuntu:2.5.21 \
bash docker/starrocks/build.sh
```

## Quick Run

Build the final Griffin image:

```bash
bash docker/starrocks/build.sh
```

Build with an external validated `BE` overlay:

```bash
STARROCKS_OVERLAY_DIR=/tmp/starrocks_src_2516/starrocks-2.5.16-src/be/output/lib \
bash docker/starrocks/build.sh
```

Run a fresh standard Griffin fuzz container from the built image:

```bash
bash docker/starrocks/scripts/run_standard_qemu_fuzz_smoke.sh
```

Optional overrides:

```bash
CONTAINER_NAME=griffin_starrocks_overlay_smoke \
IMAGE_NAME=griffin_starrocks \
WAIT_SECONDS=120 \
bash docker/starrocks/scripts/run_standard_qemu_fuzz_smoke.sh
```

The smoke script now verifies two phases by default:

- ready check: `FE` alive, `BE` under `afl-qemu-trace`, and `fuzzer_stats` exists
- growth check: wait a short window and require AFL execution counters to keep
  growing; this prefers `fuzzer_stats`, but falls back to the live `tmux` AFL
  pane when `fuzzer_stats` lags behind
- SQL check: run `SHOW BACKENDS;` and `SELECT 1;` through `isql`, and require
  at least one backend row with `Alive=true`

Useful tuning knobs:

```bash
GROWTH_WAIT_SECONDS=60 \
MIN_EXECS_DELTA=200 \
MIN_EDGES_FOUND=50 \
bash docker/starrocks/scripts/run_standard_qemu_fuzz_smoke.sh
```

If you only want startup validation and intentionally want to skip the
post-ready growth check:

```bash
VERIFY_GROWTH=0 \
bash docker/starrocks/scripts/run_standard_qemu_fuzz_smoke.sh
```

If you intentionally want to skip the SQL probe:

```bash
VERIFY_SQL=0 \
bash docker/starrocks/scripts/run_standard_qemu_fuzz_smoke.sh
```

The StarRocks image now uses `tini` as `PID 1`, so orphaned short-lived
`autodriver_odbc` workers are reaped automatically. You do not need an extra
host-side `docker run --init` for the standard smoke path above.

## Diagnostic Scripts

The following scripts are still useful, but they are diagnostic-only and should
not be confused with the validated standard Griffin fuzz path:

- `docker/starrocks/scripts/run_official_bin_qemu_crash_smoke.sh`
  Direct FE/BE/qemu/showmap/crash-mode diagnostics inside one container.
- `docker/starrocks/scripts/probe_official_docker_matrix.sh`
  Native/qemu startup screening across official tags.
- `docker/starrocks/scripts/probe_non_avx_candidates.sh`
  Batch wrapper around the official-tag matrix probes.

The standard path watcher now defaults to:

- `docker/starrocks/scripts/run_standard_qemu_fuzz_smoke.sh`

For a bounded watcher run, you can use:

```bash
CONTAINER_NAME=griffin_starrocks_watch_once \
MAX_ITERATIONS=1 \
INTERVAL_SECONDS=2 \
bash docker/starrocks/scripts/watch_starrocks_qemu_evidence.sh
```

The watcher summary now also records:

- `state` (`running` while the current iteration is in flight, `completed` after it finishes)
- `growth_pane_execs_delta`
- `followup_pane_total_execs`
- `sql_probe`

This makes short runs easier to interpret when `fuzzer_stats` is still lagging,
and prevents `latest_summary.log` from temporarily showing stale results from an
older diagnostic iteration while a new standard-path iteration is already
running. `sql_probe=ok` means the underlying smoke run also passed `SHOW BACKENDS`
and `SELECT 1`.

Check the key evidence:

```bash
docker exec griffin_starrocks_overlay_smoke bash -lc '
  ps -eo pid,ppid,cmd | grep -E "afl-fuzz|afl-qemu-trace|starrocks_be|java|attaching_all_child" | grep -v grep
  grep -E "^(start_time|run_time|execs_done|execs_per_sec|corpus_count|edges_found|bitmap_cvg|last_find|last_update)" \
    /workspace/fuzzing/fuzz_out_dir/default/fuzzer_stats
  tail -n 50 /workspace/logs/starrocks_reset_trace.log
'
```

The validated standard path must show all of the following:

- `FE` java process is alive
- `/workspace/binaries/attaching_all_child /workspace/binaries/afl-qemu-trace ./lib/starrocks_be` is alive
- `fuzzer_stats` exists and `execs_done` / `edges_found` keep increasing
- `SHOW BACKENDS;` returns a backend row with `Alive=true`
- `SELECT 1;` succeeds through `isql` on `dsnForFuzzerSelectOnly`
- `starrocks_reset_trace.log` contains `starting BE in qemu mode` and `BE thrift port 9060 is ready`

For short monitoring windows, do not rely on a single `fuzzer_stats` snapshot
alone. AFL can lag when flushing that file. If a 10-20 second sample looks
flat, also check:

- `plot_data` tail
- the live `tmux` fuzz pane
- whether `afl-fuzz`, `autodriver_odbc_v5_aflpp`, `java`, and `afl-qemu-trace` are still active

## Seed Policy

The currently validated reproducible path uses the checked-in minimal seed:

- `docker/starrocks/seeds/seed0.sql`

Its content is:

```sql
SELECT 1;
```

Do not replace this with the large MySQL select-only corpus by default.
That larger seed set can dramatically slow or stall AFL initialization and was
the main reason the formal image path previously looked broken.

## Griffin Script Skeleton

This directory now includes Griffin-compatible script skeletons for StarRocks:

- `scripts/start_all.sh`
- `scripts/run_fuzz.sh`
- `scripts/env.sh`
- `scripts/reset_lv1_qemu_mode.sh`
- `scripts/reset_lv2_qemu_mode.sh`

The current validated reset path is qemu-first and intended to keep `BE` under
`afl-qemu-trace` during the standard Griffin fuzz loop.

## AVX/AVX2 Constraint

On machines without AVX/AVX2, BE may SIGILL early in startup.

This repo now supports overlaying a locally built non-AVX2 `BE` into the final
Griffin StarRocks image via either `docker/starrocks/overlay/` or an external
directory passed with `STARROCKS_OVERLAY_DIR=...`. That is the preferred path
once a source-built `BE` has been validated under Griffin.

## Current Validated Result

The current formal image path has been reproduced with:

- standard `/workspace/scripts/start_all.sh`
- `BE` launched through `attaching_all_child + afl-qemu-trace`
- `fuzzer_stats` and `plot_data` updating normally

One verified run reached values on the order of:

- `run_time=661`
- `execs_done=115314`
- `execs_per_sec=174.31`
- `corpus_count=76`
- `edges_found=1509`
- `bitmap_cvg=0.57%`
