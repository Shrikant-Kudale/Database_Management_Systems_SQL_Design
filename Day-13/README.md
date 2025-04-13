# Day-13 (2025-04-13): SQL Views, Virtual Tables & Updatable View Rules

## 1. Theory
- A view is a stored query; it holds no data of its own (virtual table).
- Views provide security, simplification and logical data independence.
- Updatable views are usually single-table, without aggregates, DISTINCT, GROUP BY.
- SQLite views are read-only unless INSTEAD OF triggers are defined.

## 2. Notation / formulas
View V = query Q over base tables.  Querying V expands to Q at runtime (view merging).

## 3. ER / architecture sketch
```text
BASE TABLES --(query)--> VIEW --> user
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
-- Simple view
SELECT * FROM v_cs_students;

-- Join view
SELECT * FROM v_grades ORDER BY name;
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

> Revision note 2: reviewed definitions and examples for Day-13.

> Revision note 4: reviewed definitions and examples for Day-13.

> Revision note 6: reviewed definitions and examples for Day-13.

> Revision note 8: reviewed definitions and examples for Day-13.

> Revision note 9: reviewed definitions and examples for Day-13.
