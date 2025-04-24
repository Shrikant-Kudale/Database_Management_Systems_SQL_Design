#!/usr/bin/env python3
r"""Day 24 - Transaction Schedules, Serializability & Precedence Graphs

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
    ('Conflict edges Ti -> Tj', "SELECT DISTINCT a.txn AS frm, b.txn AS tto FROM schedule a JOIN schedule b ON a.item = b.item AND a.txn <> b.txn AND a.step < b.step AND (a.op = 'W' OR b.op = 'W')"),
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
        edges = {(f, t) for f, t in conn.execute(
            "SELECT DISTINCT a.txn, b.txn FROM schedule a JOIN schedule b ON a.item=b.item "
            "AND a.txn<>b.txn AND a.step<b.step AND (a.op='W' OR b.op='W')")}
        def has_cycle(edges):
            nodes = {n for e in edges for n in e}
            def dfs(n, stack):
                if n in stack: return True
                return any(dfs(t, stack | {n}) for f, t in edges if f == n)
            return any(dfs(n, frozenset()) for n in nodes)
        print("edges:", sorted(edges), "-> conflict serializable:", not has_cycle(edges))
        csv_text, json_text = export(*first)
        print("\nCSV export:\n" + csv_text)
        print("JSON export:\n" + json_text)


if __name__ == "__main__":
    main()
