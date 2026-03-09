#!/usr/bin/env python3
import argparse
import csv
import io
import re
import sys
import tempfile
from pathlib import Path

import mysql.connector
import psycopg2
from psycopg2.extensions import ISOLATION_LEVEL_AUTOCOMMIT


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description=(
            "Run a testcase that contains one or more single-select statements "
            "and report how many statements succeeded or failed."
        )
    )
    parser.add_argument("--db", required=True, choices=["mysql", "postgresql"])
    parser.add_argument("--input", required=True)
    parser.add_argument("--workdir")
    parser.add_argument("--host")
    parser.add_argument("--port", type=int)
    parser.add_argument("--user")
    parser.add_argument("--password", default="")
    parser.add_argument("--database")
    return parser.parse_args()


def default_connection_params(args: argparse.Namespace) -> dict:
    if args.db == "mysql":
        return {
            "host": args.host or "127.0.0.1",
            "port": args.port or 3306,
            "user": args.user or "root",
            "password": args.password,
            "database": args.database or "mysql",
        }
    return {
        "host": args.host or "127.0.0.1",
        "port": args.port or 5432,
        "user": args.user or "postgres",
        "password": args.password,
        "database": args.database or "postgres",
    }


def split_statements(data: bytes) -> list[str]:
    if b"\x00" in data:
        parts = re.split(rb"\x00+\n*", data)
    else:
        parts = [data]

    statements = []
    for part in parts:
        text = part.decode("utf-8", errors="replace").strip()
        if text:
            statements.append(text)
    return statements


def write_statements(split_dir: Path, statements: list[str]) -> None:
    split_dir.mkdir(parents=True, exist_ok=True)
    for idx, statement in enumerate(statements):
        path = split_dir / f"{idx:06d}.sql"
        path.write_text(statement + "\n", encoding="utf-8")


def format_rows(rows, headers) -> str:
    out = io.StringIO()
    writer = csv.writer(out, delimiter="\t", lineterminator="\n")
    if headers:
        writer.writerow(headers)
    for row in rows:
        writer.writerow(["NULL" if value is None else str(value) for value in row])
    return out.getvalue()


def execute_postgresql(connection, sql: str) -> str:
    with connection.cursor() as cursor:
        cursor.execute(sql)
        if cursor.description:
            rows = cursor.fetchall()
            headers = [desc[0] for desc in cursor.description]
            return format_rows(rows, headers)
        return ""


def execute_mysql(connection, sql: str) -> str:
    cursor = connection.cursor(buffered=True)
    try:
        cursor.execute(sql)
        if cursor.with_rows:
            rows = cursor.fetchall()
            headers = list(cursor.column_names)
            return format_rows(rows, headers)
        return ""
    finally:
        cursor.close()


def connect(args: argparse.Namespace, params: dict):
    if args.db == "mysql":
        connection = mysql.connector.connect(
            host=params["host"],
            port=params["port"],
            user=params["user"],
            password=params["password"],
            database=params["database"],
            autocommit=True,
            connection_timeout=5,
        )
        return connection

    connection = psycopg2.connect(
        host=params["host"],
        port=params["port"],
        user=params["user"],
        password=params["password"],
        dbname=params["database"],
        connect_timeout=5,
    )
    connection.set_isolation_level(ISOLATION_LEVEL_AUTOCOMMIT)
    return connection


def main() -> int:
    args = parse_args()
    input_path = Path(args.input)
    if not input_path.is_file():
        print(f"Input file not found: {input_path}", file=sys.stderr)
        return 1

    params = default_connection_params(args)
    workdir = Path(args.workdir) if args.workdir else Path(tempfile.mkdtemp())
    workdir.mkdir(parents=True, exist_ok=True)

    split_dir = workdir / "statements"
    summary_path = workdir / "summary.tsv"

    statements = split_statements(input_path.read_bytes())
    write_statements(split_dir, statements)
    (workdir / "count.txt").write_text(str(len(statements)), encoding="utf-8")
    summary_path.write_text("", encoding="utf-8")

    print(f"DB: {args.db}")
    print(
        "Connection: "
        f"{params['user']}@{params['host']}:{params['port']}/{params['database']}"
    )
    print(f"Input: {input_path}")
    print(f"Workdir: {workdir}")

    if not statements:
        print("Total statements: 0")
        print("Succeeded: 0")
        print("Failed: 0")
        print()
        print("Failures: none")
        return 0

    try:
        connection = connect(args, params)
    except Exception as exc:
        print(f"Connection failed: {exc}", file=sys.stderr)
        return 1

    success = 0
    fail = 0
    failed_indices: list[str] = []

    try:
        with summary_path.open("a", encoding="utf-8") as summary_file:
            for idx, sql in enumerate(statements):
                statement_id = f"{idx:06d}"
                stdout_path = workdir / f"{statement_id}.stdout"
                stderr_path = workdir / f"{statement_id}.stderr"

                try:
                    if args.db == "mysql":
                        output = execute_mysql(connection, sql)
                    else:
                        output = execute_postgresql(connection, sql)
                    stdout_path.write_text(output, encoding="utf-8")
                    stderr_path.write_text("", encoding="utf-8")
                    summary_file.write(f"{statement_id}\tOK\n")
                    success += 1
                except Exception as exc:
                    if args.db == "postgresql":
                        connection.rollback()
                    stdout_path.write_text("", encoding="utf-8")
                    stderr_path.write_text(f"{exc}\n", encoding="utf-8")
                    summary_file.write(f"{statement_id}\tFAIL\n")
                    fail += 1
                    failed_indices.append(statement_id)
    finally:
        connection.close()

    print(f"Total statements: {len(statements)}")
    print(f"Succeeded: {success}")
    print(f"Failed: {fail}")
    print()

    if not failed_indices:
        print("Failures: none")
        return 0

    print("Failures:")
    for statement_id in failed_indices:
        sql_path = split_dir / f"{statement_id}.sql"
        stderr_path = workdir / f"{statement_id}.stderr"
        print(f"--- Statement {statement_id} ---")
        print(sql_path.read_text(encoding="utf-8"), end="")
        print()
        print(f"--- Error {statement_id} ---")
        print(stderr_path.read_text(encoding="utf-8"), end="")
        print()

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
