#!/usr/bin/env python3
r"""Day 06 - Relational Algebra — Selection ($\sigma$), Projection ($\pi$) & Set Operations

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
    ('sigma dept=CS and gpa>8, pi name', "SELECT DISTINCT name FROM student WHERE dept = 'CS' AND gpa > 8"),
    ('Union', 'SELECT sid FROM cs_students UNION SELECT sid FROM db_students'),
    ('Intersection', 'SELECT sid FROM cs_students INTERSECT SELECT sid FROM db_students'),
    ('Difference', 'SELECT sid FROM cs_students EXCEPT SELECT sid FROM db_students'),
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
        csv_text, json_text = export(*first)
        print("\nCSV export:\n" + csv_text)
        print("JSON export:\n" + json_text)


if __name__ == "__main__":
    main()
