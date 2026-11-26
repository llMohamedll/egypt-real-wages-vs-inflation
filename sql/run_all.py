#!/usr/bin/env python3
"""Load the processed analysis CSV into an in-memory SQLite database and run every
query in sql/*.sql.

The CSV is the single source of truth; this runner only provides the `wages`
table, so any SQL client can reproduce the same results:

    sqlite3 -header -column data/processed/egypt_real_wages_quarterly_analysis.csv \
        "SELECT * FROM wages LIMIT 5;"

Usage:
    python sql/run_all.py               # print every result set
    python sql/run_all.py gender_gap    # run one file (name without .sql)
"""

from __future__ import annotations

import sqlite3
import sys
from pathlib import Path

import pandas as pd

ROOT = Path(__file__).resolve().parents[1]
CSV = ROOT / "data" / "processed" / "egypt_real_wages_quarterly_analysis.csv"


def load(conn: sqlite3.Connection) -> None:
    df = pd.read_csv(CSV)
    df.to_sql("wages", conn, index=False, if_exists="replace")


def main(argv: list[str]) -> int:
    if not CSV.exists():
        print(f"missing {CSV}; run the notebook first", file=sys.stderr)
        return 1

    only = argv[1] if len(argv) > 1 else None
    files = sorted((ROOT / "sql").glob("*.sql"))
    if only:
        files = [f for f in files if f.stem == only]
        if not files:
            print(f"no such query: {only}", file=sys.stderr)
            return 1

    conn = sqlite3.connect(":memory:")
    load(conn)

    for path in files:
        sql = path.read_text()
        # sqlite3.execute can only run one statement at a time
        statements = [s.strip() for s in sql.split(";") if s.strip()]
        print(f"\n{'=' * 78}\n{path.name}\n{'=' * 78}")
        for stmt in statements:
            if not stmt or all(line.strip().startswith("--") or not line.strip()
                               for line in stmt.splitlines()):
                continue
            try:
                rows = pd.read_sql_query(stmt, conn)
            except Exception as exc:  # noqa: BLE001 - report and continue
                print(f"FAILED: {exc}", file=sys.stderr)
                return 1
            print(rows.to_string(index=False))
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
