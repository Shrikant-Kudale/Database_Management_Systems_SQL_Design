# Day-19 (2025-04-19): Connecting Python to Relational Databases (sqlite3 & Parameterized Queries)

## 1. Theory
- sqlite3.connect() returns a connection; cursor.execute() runs SQL.
- Parameterized queries (? placeholders) prevent SQL injection - never format user input into SQL strings.
- commit() persists changes; rollback() undoes them; connections are context managers for transactions.
- row_factory = sqlite3.Row gives dict-like rows.

## 2. Notation / formulas
Pattern: conn = sqlite3.connect(db); cur = conn.execute(sql, params); conn.commit()

## 3. ER / architecture sketch
```text
Python app --(DB-API)--> sqlite3 driver --> database file
```

## 4. SQL walkthrough (`db_lab.sql`)
Schema and sample data (excerpt):
```sql
DROP TABLE IF EXISTS users;
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY AUTOINCREMENT,
    username TEXT NOT NULL UNIQUE,
    email TEXT,
    age INTEGER CHECK (age >= 0)
);
INSERT INTO users (username,email,age) VALUES ('asha','asha@x.com',21),('ben','ben@x.com',22);
-- Unsafe (never do this):   "SELECT * FROM users WHERE username = '" + name + "'"
-- Safe: use placeholders:   conn.execute("SELECT * FROM users WHERE username = ?", (name,))
```
Sample queries:
```sql
-- All users
SELECT user_id, username, age FROM users;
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

> Revision note 2: reviewed definitions and examples for Day-19.

> Revision note 4: reviewed definitions and examples for Day-19.

> Revision note 5: reviewed definitions and examples for Day-19.

> Revision note 7: reviewed definitions and examples for Day-19.

> Revision note 9: reviewed definitions and examples for Day-19.

> Revision note 10: reviewed definitions and examples for Day-19.
