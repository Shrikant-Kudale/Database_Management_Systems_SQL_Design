# Day-30 (2025-04-30): Capstone — University Course Registration Normalized DB & Python CLI

## 1. Theory
- Design: students, courses, instructors, departments, enrolments in 3NF/BCNF.
- Constraints: PK/FK, CHECK on credits, UNIQUE course codes, capacity checks.
- Python CLI uses parameterized queries and transactions.
- Reporting uses joins, aggregates, views and indexes learned throughout the month.

## 2. Notation / formulas
Schema: DEPARTMENT(dept_id), STUDENT(sid, dept_id), COURSE(cid, dept_id, capacity), ENROLMENT(sid, cid, semester, grade)

## 3. ER / architecture sketch
```text
[DEPARTMENT]1--N[STUDENT]  [DEPARTMENT]1--N[COURSE]
[STUDENT]M--N[COURSE]  via ENROLMENT(sid,cid,semester,grade)
```

## 4. SQL walkthrough (`db_lab.sql`)
Schema and sample data (excerpt):
```sql
PRAGMA foreign_keys = ON;
DROP VIEW IF EXISTS v_course_load;
DROP TABLE IF EXISTS enrolment;
DROP TABLE IF EXISTS course_cap;
DROP TABLE IF EXISTS student_cap;
DROP TABLE IF EXISTS dept_cap;
CREATE TABLE dept_cap (dept_id INTEGER PRIMARY KEY, dept_name TEXT NOT NULL UNIQUE);
CREATE TABLE student_cap (sid INTEGER PRIMARY KEY, name TEXT NOT NULL, dept_id INTEGER REFERENCES dept_cap(dept_id));
CREATE TABLE course_cap (
    cid TEXT PRIMARY KEY, title TEXT NOT NULL,
    credits INTEGER CHECK (credits BETWEEN 1 AND 6),
    capacity INTEGER NOT NULL CHECK (capacity > 0),
    dept_id INTEGER REFERENCES dept_cap(dept_id)
);
```
Sample queries:
```sql
-- Course load
SELECT * FROM v_course_load;

-- Student roster
SELECT s.name, c.title FROM enrolment e JOIN student_cap s ON s.sid = e.sid JOIN course_cap c ON c.cid = e.cid;
```

## 5. Python demo (`db_demo.py`)
`db_demo.py` builds an in-memory SQLite database from `db_lab.sql`, runs the queries above, and prints results plus
CSV/JSON exports.
```bash
python db_demo.py
```

## Python library cheat sheet

```python
import sqlite3, csv, json, io
from contextlib import closing, contextmanager

with closing(sqlite3.connect(":memory:")) as conn:      # contextlib.closing closes the connection
    conn.execute("CREATE TABLE t (id INTEGER PRIMARY KEY, name TEXT)")
    conn.executemany("INSERT INTO t (name) VALUES (?)", [("a",), ("b",)])   # parameterized
    rows = conn.execute("SELECT * FROM t").fetchall()

buf = io.StringIO(); csv.writer(buf).writerows(rows)    # csv: write rows as text
print(buf.getvalue())
print(json.dumps([{"id": r[0], "name": r[1]} for r in rows]))   # json: serialize rows
```

- `sqlite3`: connect, execute, executemany, commit/rollback, `row_factory`.
- `csv`: import/export tabular data.  `json`: documents and API-style output.
- `contextlib`: `closing` and `@contextmanager` for safe resource and transaction handling.

## 6. Practice
1. Explain in your own words why this topic matters for database design.
2. Modify `db_lab.sql` with new sample rows and predict each query's output before running it.
3. Write one query or Python helper that extends the demo.

> Revision note 2: reviewed definitions and examples for Day-30.

> Revision note 4: reviewed definitions and examples for Day-30.

> Revision note 5: reviewed definitions and examples for Day-30.

> Revision note 7: reviewed definitions and examples for Day-30.

> Revision note 9: reviewed definitions and examples for Day-30.

> Revision note 10: reviewed definitions and examples for Day-30.
