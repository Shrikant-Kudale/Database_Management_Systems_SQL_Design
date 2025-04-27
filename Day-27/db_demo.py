#!/usr/bin/env python3
r"""Day 27 - Deadlock Handling in Databases — Wait-For Graphs, Wait-Die & Wound-Wait

Loads db_lab.sql into an in-memory SQLite database, runs demo queries,
and exports the first result to CSV/JSON text using csv, json and contextlib.
"""
import csv
import io
import json
import sqlite3
from contextlib import closing, redirect_stdout
from pathlib import Path

HERE = Path(__file__).parent
QUERIES = [
    ('Wait-Die decisions', "SELECT w.waiter, w.holder, CASE WHEN a.ts < b.ts THEN 'WAIT' ELSE 'DIE' END AS wait_die FROM wait_for w JOIN txn_ts a ON a.txn = w.waiter JOIN txn_ts b ON b.txn = w.holder"),
    ('Wound-Wait decisions', "SELECT w.waiter, w.holder, CASE WHEN a.ts < b.ts THEN 'WOUND holder' ELSE 'WAIT' END AS wound_wait FROM wait_for w JOIN txn_ts a ON a.txn = w.waiter JOIN txn_ts b ON b.txn = w.holder"),
]


def build(conn):
    """Create schema and sample data from the SQL lab file."""
    conn.executescript((HERE / "db_lab.sql").read_text(encoding="utf-8"))


def show(conn, title, sql):
    """Run one query and print the rows."""
    cur = conn.execute(sql)
    rows = cur.fetchall()
    print(f"\n-- {title}")
    for row in rows:
        print("  ", tuple(row))
    return cur.description, rows


def export(description, rows):
    """Return CSV and JSON renderings of a result set."""
    if not description:
        return "", "[]"
    cols = [c[0] for c in description]
    buf = io.StringIO()
    csv.writer(buf).writerows([cols, *rows])
    return buf.getvalue(), json.dumps([dict(zip(cols, r)) for r in rows], indent=2)


def main():
    with closing(sqlite3.connect(":memory:")) as conn:
        build(conn)
        first = None
        for title, sql in QUERIES:
            result = show(conn, title, sql)
            first = first or result
        edges = conn.execute("SELECT waiter, holder FROM wait_for").fetchall()
        def cycle_from(start, node, seen):
            for f, t in edges:
                if f == node:
                    if t == start or (t not in seen and cycle_from(start, t, seen | {t})):
                        return True
            return False
        print("deadlock detected:", any(cycle_from(n, n, {n}) for n, _ in edges))
        csv_text, json_text = export(*first)
        print("\nCSV export:\n" + csv_text)
        print("JSON export:\n" + json_text)


if __name__ == "__main__":
    main()
