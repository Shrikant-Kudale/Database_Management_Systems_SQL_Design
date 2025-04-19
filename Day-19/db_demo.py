#!/usr/bin/env python3
r"""Day 19 - Connecting Python to Relational Databases (sqlite3 & Parameterized Queries)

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
    ('All users', 'SELECT user_id, username, age FROM users'),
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
        name = "asha' OR '1'='1"          # a typical injection attempt
        safe = conn.execute("SELECT * FROM users WHERE username = ?", (name,)).fetchall()
        print("injection attempt returns:", safe)       # [] because it is treated as data
        conn.executemany("INSERT INTO users (username,email,age) VALUES (?,?,?)",
                         [("chitra", "c@x.com", 23), ("dev", "d@x.com", 24)])
        conn.row_factory = sqlite3.Row
        for row in conn.execute("SELECT * FROM users WHERE age > ?", (21,)):
            print(dict(row))
        csv_text, json_text = export(*first)
        print("\nCSV export:\n" + csv_text)
        print("JSON export:\n" + json_text)


if __name__ == "__main__":
    main()
