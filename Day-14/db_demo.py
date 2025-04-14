#!/usr/bin/env python3
r"""Day 14 - Functional Dependencies & Armstrong's Axioms (Attribute Closure $X^+$)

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
    ('A->B violations (expect none)', 'SELECT a FROM r_rel GROUP BY a HAVING COUNT(DISTINCT b) > 1'),
    ('B->A violations (expect rows)', 'SELECT b FROM r_rel GROUP BY b HAVING COUNT(DISTINCT a) > 1'),
    ('Stored FD set', 'SELECT * FROM fd'),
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
        def closure(attrs, fds):
            result = set(attrs)
            changed = True
            while changed:
                changed = False
                for lhs, rhs in fds:
                    if set(lhs) <= result and not set(rhs) <= result:
                        result |= set(rhs)
                        changed = True
            return result

        fds = conn.execute("SELECT lhs, rhs FROM fd").fetchall()
        print("{A}+ =", sorted(closure("A", fds)))
        print("{B}+ =", sorted(closure("B", fds)))
        csv_text, json_text = export(*first)
        print("\nCSV export:\n" + csv_text)
        print("JSON export:\n" + json_text)


if __name__ == "__main__":
    main()
