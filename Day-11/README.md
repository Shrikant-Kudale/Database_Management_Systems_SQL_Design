# Day-11 (2025-04-11): SQL Joins — INNER, LEFT, RIGHT, FULL OUTER & SELF JOIN

## 1. Theory
- INNER JOIN keeps matching rows only; LEFT JOIN keeps all left rows with NULLs for non-matches.
- RIGHT and FULL OUTER JOIN need SQLite 3.39+; older versions emulate them with LEFT JOIN + UNION.
- Self join compares a table with itself using two aliases.
- Always join on keys to avoid accidental Cartesian products.

## 2. Notation / formulas
Left outer join $R ⟕ S$ keeps unmatched tuples of $R$ padded with NULL.

## 3. ER / architecture sketch
```text
student ---<enrol>--- course
Dev (no enrol row) appears only in LEFT/FULL joins
```

## 4. SQL walkthrough (`db_lab.sql`)
Schema and sample data (excerpt):
```sql
DROP TABLE IF EXISTS enrol;
DROP TABLE IF EXISTS course;
DROP TABLE IF EXISTS student;
CREATE TABLE student (
    sid  INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    dept TEXT,
    gpa  REAL CHECK (gpa BETWEEN 0 AND 10)
);
CREATE TABLE course (
    cid     TEXT PRIMARY KEY,
    title   TEXT NOT NULL,
    credits INTEGER DEFAULT 3
);
```
Sample queries:
```sql
-- INNER
SELECT s.name, e.cid FROM student s INNER JOIN enrol e ON e.sid = s.sid;

-- LEFT (keeps Dev)
SELECT s.name, e.cid FROM student s LEFT JOIN enrol e ON e.sid = s.sid;

-- RIGHT emulated (courses without students)
SELECT c.title, e.sid FROM course c LEFT JOIN enrol e ON e.cid = c.cid;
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

> Revision note 2: reviewed definitions and examples for Day-11.

> Revision note 4: reviewed definitions and examples for Day-11.

> Revision note 6: reviewed definitions and examples for Day-11.

> Revision note 8: reviewed definitions and examples for Day-11.

> Revision note 9: reviewed definitions and examples for Day-11.
