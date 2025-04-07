# Day-07 (2025-04-07): Relational Algebra — Joins ($\bowtie$), Division ($\div$) & Rename ($\rho$)

## 1. Theory
- Theta join = selection over a Cartesian product; natural join equates common attributes.
- Division finds tuples related to ALL tuples of another relation.
- Rename rho gives a relation or attributes new names (needed for self joins).
- SQL has no division operator; use double NOT EXISTS or counting.

## 2. Notation / formulas
$R \bowtie_\theta S = \sigma_\theta(R \times S)$,  $R \div S$,  $\rho_{T(a,b)}(R)$

## 3. ER / architecture sketch
```text
ENROL(sid,cid) ÷ DB_COURSES(cid) = students enrolled in EVERY listed course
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
-- Natural-style join
SELECT s.name, e.cid FROM student s JOIN enrol e ON e.sid = s.sid;

-- Division: students taking ALL required courses
SELECT s.name FROM student s WHERE NOT EXISTS (SELECT cid FROM required r WHERE NOT EXISTS (SELECT 1 FROM enrol e WHERE e.sid = s.sid AND e.cid = r.cid));

-- Rename (alias) self pairs
SELECT a.name AS s1, b.name AS s2 FROM student a JOIN student b ON a.dept = b.dept AND a.sid < b.sid;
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

> Revision note 3: reviewed definitions and examples for Day-07.

> Revision note 5: reviewed definitions and examples for Day-07.

> Revision note 7: reviewed definitions and examples for Day-07.
