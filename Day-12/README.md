# Day-12 (2025-04-12): Subqueries — Single-Row, Multi-Row (IN, EXISTS, ANY, ALL) & Correlated

## 1. Theory
- A scalar (single-row) subquery returns one value and can be used with =, >, <.
- Multi-row subqueries use IN, EXISTS, ANY and ALL (SQLite lacks ANY/ALL: use MIN/MAX or EXISTS).
- Correlated subqueries reference the outer query and run once per outer row.
- Many subqueries can be rewritten as joins.

## 2. Notation / formulas
$x > ALL(S) \equiv x > \max(S)$;  $x > ANY(S) \equiv x > \min(S)$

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
-- Scalar subquery
SELECT name FROM student WHERE gpa > (SELECT AVG(gpa) FROM student);

-- IN
SELECT name FROM student WHERE sid IN (SELECT sid FROM enrol WHERE cid = 'DB101');

-- EXISTS (correlated)
SELECT name FROM student s WHERE EXISTS (SELECT 1 FROM enrol e WHERE e.sid = s.sid AND e.grade = 'A');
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

> Revision note 2: reviewed definitions and examples for Day-12.

> Revision note 4: reviewed definitions and examples for Day-12.

> Revision note 6: reviewed definitions and examples for Day-12.

> Revision note 8: reviewed definitions and examples for Day-12.
