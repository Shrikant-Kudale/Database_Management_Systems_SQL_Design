#!/usr/bin/env python3
r"""Day 28 - Database Recovery — Write-Ahead Logging (WAL), Checkpoints & Shadow Paging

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
    ('Committed transactions (REDO)', "SELECT DISTINCT txn FROM wal_log WHERE kind = 'COMMIT'"),
    ('Uncommitted updates (UNDO)', "SELECT txn, item, old_val FROM wal_log WHERE kind = 'UPDATE' AND txn NOT IN (SELECT txn FROM wal_log WHERE kind = 'COMMIT')"),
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
        committed = {r[0] for r in conn.execute("SELECT txn FROM wal_log WHERE kind='COMMIT'")}
        for txn, item, old, new in conn.execute("SELECT txn,item,old_val,new_val FROM wal_log WHERE kind='UPDATE' ORDER BY lsn"):
            val = new if txn in committed else old        # REDO committed, UNDO others
            conn.execute("UPDATE data_page SET value=? WHERE item=?", (val, item))
        print("recovered state:", conn.execute("SELECT * FROM data_page").fetchall())
        # Tip: on a file database, PRAGMA journal_mode=WAL enables SQLite's own write-ahead log.
        csv_text, json_text = export(*first)
        print("\nCSV export:\n" + csv_text)
        print("JSON export:\n" + json_text)


if __name__ == "__main__":
    main()
