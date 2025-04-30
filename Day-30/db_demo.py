#!/usr/bin/env python3
r"""Day 30 - Capstone — University Course Registration Normalized DB & Python CLI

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
    ('Course load', 'SELECT * FROM v_course_load'),
    ('Student roster', 'SELECT s.name, c.title FROM enrolment e JOIN student_cap s ON s.sid = e.sid JOIN course_cap c ON c.cid = e.cid'),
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
        import sys
        def enrol(sid, cid, sem="2025S"):
            load = conn.execute("SELECT capacity, enrolled FROM v_course_load WHERE cid = ?", (cid,)).fetchone()
            if load is None or load[1] >= load[0]:
                return "REJECTED: course missing or full"
            conn.execute("INSERT INTO enrolment (sid,cid,semester) VALUES (?,?,?)", (sid, cid, sem))
            conn.commit()
            return "ENROLLED"
        args = sys.argv[1:]
        if args[:1] == ["enrol"] and len(args) == 3:
            print(enrol(int(args[1]), args[2]))
        else:
            print("usage: python db_demo.py enrol <sid> <cid>   (demo: student 3 -> CS101)")
            print(enrol(3, "CS101"))
        csv_text, json_text = export(*first)
        print("\nCSV export:\n" + csv_text)
        print("JSON export:\n" + json_text)


if __name__ == "__main__":
    main()
