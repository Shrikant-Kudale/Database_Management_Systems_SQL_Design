# Day-09 (2025-04-09): SQL DML & DQL Basics — INSERT, UPDATE, DELETE, SELECT & WHERE

## 1. Theory
- INSERT adds rows, UPDATE modifies rows, DELETE removes rows - always use WHERE for UPDATE/DELETE.
- SELECT with WHERE, ORDER BY, LIMIT, LIKE, BETWEEN, IN and IS NULL.
- NULL uses three-valued logic: comparisons with NULL are UNKNOWN.
- Prefer explicit column lists in INSERT.

## 2. Notation / formulas
SQL: SELECT cols FROM R WHERE p  corresponds to  $\pi_{cols}(\sigma_p(R))$

## 3. ER / architecture sketch
```text
[STUDENT]--(enrols in, M:N)--[COURSE]
   sid PK                  cid PK
   name                    title
   dept, gpa               credits
(The M:N link becomes the ENROL table with PK (sid, cid).)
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
-- WHERE with LIKE/BETWEEN
SELECT name, gpa FROM student WHERE name LIKE '%a' AND gpa BETWEEN 7 AND 9 ORDER BY gpa DESC;

-- NULL test
SELECT name FROM student WHERE dept IS NOT NULL LIMIT 3;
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

> Revision note 2: reviewed definitions and examples for Day-09.

> Revision note 4: reviewed definitions and examples for Day-09.

> Revision note 5: reviewed definitions and examples for Day-09.

> Revision note 7: reviewed definitions and examples for Day-09.

> Revision note 9: reviewed definitions and examples for Day-09.

> Revision note 10: reviewed definitions and examples for Day-09.
