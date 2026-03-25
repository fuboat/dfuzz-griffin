---
name: build-dbms-docker-images
description: "Rebuild dfuzz-griffin Docker images in the required two-step order: first refresh the base griffin image/toolchain with docker/build_in_docker.sh, then build one or more DBMS-specific images with docker/dbname/build.sh. Use when asked to rebuild, update, or sync Docker images before fuzzing."
---

# Build DBMS Docker Images

Use this workflow to rebuild images in the correct dependency order.

## Required Order

1. Rebuild or update the base griffin image from `docker/`.

```bash
cd docker
./build_in_docker.sh
```

2. Build the target DBMS image in `docker/<dbms>/`.

```bash
cd docker/<dbms>
./build.sh
```

Do not skip step 1 when you need latest tool code inside images.

## Standard Execution Example

```bash
cd /path/to/dfuzz-griffin

cd docker
./build_in_docker.sh

cd /path/to/dfuzz-griffin/docker/mysql
./build.sh
```

For multiple DBMS targets, run step 2 separately in each DBMS directory after step 1 completes.

## Quick Checks

- Confirm expected images exist:

```bash
docker images | rg '^griffin_'
```

- If a DBMS `build.sh` fails due to base/tool mismatch, rerun step 1 and then rerun step 2.
