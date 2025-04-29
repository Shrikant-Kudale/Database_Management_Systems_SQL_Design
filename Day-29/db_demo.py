#!/usr/bin/env python3
r"""Day 29 - Introduction to NoSQL Databases — Document, Key-Value & CAP Theorem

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
    ('Key-value lookup', "SELECT v FROM kv_store WHERE k = 'user:1'"),
    ('Document field query', "SELECT json_extract(body,'$.name') AS name FROM docs WHERE json_extract(body,'$.city') = 'Pune'"),
    ('Prefix scan', "SELECT k FROM kv_store WHERE k LIKE 'user:%'"),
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
        import json
        doc = json.loads(conn.execute("SELECT body FROM docs WHERE id = 1").fetchone()[0])
        doc["skills"].append("nosql")
        conn.execute("UPDATE docs SET body = ? WHERE id = 1", (json.dumps(doc),))
        print(json.dumps(doc, indent=2))
        csv_text, json_text = export(*first)
        print("\nCSV export:\n" + csv_text)
        print("JSON export:\n" + json_text)


if __name__ == "__main__":
    main()
