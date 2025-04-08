# Day-08 (2025-04-08): SQL DDL Commands — CREATE, ALTER, DROP & Integrity Constraints

## 1. Theory
- CREATE defines tables; ALTER changes them; DROP removes them.
- Constraints: PRIMARY KEY, UNIQUE, NOT NULL, CHECK, DEFAULT, FOREIGN KEY.
- SQLite supports ALTER TABLE ADD COLUMN / RENAME but limited DROP COLUMN support in old versions.
- Enable foreign keys in SQLite with PRAGMA foreign_keys = ON.

## 2. Notation / formulas
DDL = schema definition; DML = data change; DQL = querying.

## 3. ER / architecture sketch
```text
CREATE TABLE -> [catalog entry] -> constraints checked on every INSERT/UPDATE
```

## 4. SQL walkthrough (`db_lab.sql`)
Schema and sample data (excerpt):
```sql
PRAGMA foreign_keys = ON;
DROP TABLE IF EXISTS employee_ddl;
DROP TABLE IF EXISTS dept_ddl;
CREATE TABLE dept_ddl (
    dept_id INTEGER PRIMARY KEY,
    name    TEXT NOT NULL UNIQUE
);
CREATE TABLE employee_ddl (
    emp_id  INTEGER PRIMARY KEY,
    name    TEXT NOT NULL,
    salary  REAL DEFAULT 30000 CHECK (salary >= 0),
    dept_id INTEGER,
    FOREIGN KEY (dept_id) REFERENCES dept_ddl(dept_id) ON DELETE SET NULL
);
```
Sample queries:
```sql
-- Schema as stored in the catalog
SELECT name, type FROM sqlite_master WHERE name LIKE '%ddl' ORDER BY name;

-- Defaults applied
SELECT name, salary FROM staff_ddl;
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

> Revision note 2: reviewed definitions and examples for Day-08.

> Revision note 4: reviewed definitions and examples for Day-08.

> Revision note 6: reviewed definitions and examples for Day-08.

> Revision note 8: reviewed definitions and examples for Day-08.

> Revision note 9: reviewed definitions and examples for Day-08.
