---
name: single-select-execution
description: Execute a testcase that contains multiple single-select SQL statements and report per-statement success or failure. Use when working in dfuzz-griffin and asked to run single-select-converted testcase files, especially mutator outputs from libsingle_select_converter.so, against MySQL or PostgreSQL and summarize total statements, successful statements, failed statements, and the failed SQL plus error messages.
---

# Single Select Execution

Use the bundled script to run a multi-statement single-select testcase against a local database listener over TCP.

## Workflow

1. Choose the database.
Supported values are `mysql` and `postgresql`.

2. Choose the input testcase file.
This skill targets the mutator-style format produced by `libsingle_select_converter.so`, where statements are typically separated by `;\0\n`.
If the file has no NUL byte, the script treats the whole file as one statement.

3. Run the script.

```bash
skills/single-select-execution/scripts/run_single_select_execution.sh \
  --db postgresql \
  --input /tmp/single-select-case.bin
```

Defaults:
- `mysql` connects to `127.0.0.1:3306` as `root`, database `mysql`
- `postgresql` connects to `127.0.0.1:5432` as `postgres`, database `postgres`

Override the connection when needed:

```bash
skills/single-select-execution/scripts/run_single_select_execution.sh \
  --db mysql \
  --host 127.0.0.1 \
  --port 3306 \
  --user root \
  --database mysql \
  --input /tmp/single-select-case.bin
```

Optionally keep all split statements and stderr/stdout files in a chosen directory:

```bash
skills/single-select-execution/scripts/run_single_select_execution.sh \
  --db postgresql \
  --input /tmp/single-select-case.bin \
  --workdir /tmp/single-select-run
```

## Output

The script prints:
- total statements
- succeeded statements
- failed statements
- connection target
- each failed statement SQL text
- each failed statement stderr output
- the working directory containing:
  - `statements/000000.sql`, `statements/000001.sql`, ...
  - per-statement `.stdout` and `.stderr`
  - `summary.tsv`

## Notes

- MySQL execution uses Python `mysql.connector` over TCP and defaults to `127.0.0.1:3306`.
- PostgreSQL execution uses Python `psycopg2` over TCP and defaults to `127.0.0.1:5432`.
- `--password` defaults to empty string; pass it explicitly if your local listener requires one.
- Use this skill for execution and failure analysis, not for generating the single-select testcase itself.
