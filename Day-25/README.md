# Day-25 (2025-04-25): Concurrency Anomalies — Dirty Read, Non-Repeatable Read & Phantom Read

## 1. Theory
- Dirty read: reading uncommitted data that is later rolled back.
- Non-repeatable read: the same row read twice gives different values.
- Phantom read: the same range query returns new rows the second time.
- Isolation levels: READ UNCOMMITTED, READ COMMITTED, REPEATABLE READ, SERIALIZABLE.

## 2. Notation / formulas
Isolation level -> anomalies prevented:  RU: none | RC: dirty | RR: dirty+non-repeatable | SER: all

## 3. ER / architecture sketch
```text
T1: R(x)=100 ...............  R(x)=150   <- non-repeatable
T2:        W(x)=150 COMMIT
```

## 4. SQL walkthrough (`db_lab.sql`)
Schema and sample data (excerpt):
```sql
DROP TABLE IF EXISTS anomaly_demo;
DROP TABLE IF EXISTS isolation_levels;
CREATE TABLE anomaly_demo (id INTEGER PRIMARY KEY, label TEXT, value INTEGER);
INSERT INTO anomaly_demo VALUES (1,'x',100),(2,'y',200);
-- Isolation level / anomaly matrix (1 = possible, 0 = prevented)
CREATE TABLE isolation_levels (level_name TEXT PRIMARY KEY, dirty INTEGER, non_repeatable INTEGER, phantom INTEGER);
INSERT INTO isolation_levels VALUES
 ('READ UNCOMMITTED',1,1,1),
 ('READ COMMITTED',0,1,1),
 ('REPEATABLE READ',0,0,1),
 ('SERIALIZABLE',0,0,0);
-- SQLite is SERIALIZABLE by default for a single writer, so anomalies are shown as timelines.
```
Sample queries:
```sql
-- Matrix
SELECT * FROM isolation_levels;

-- Levels that stop phantoms
SELECT level_name FROM isolation_levels WHERE phantom = 0;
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

> Revision note 2: reviewed definitions and examples for Day-25.

> Revision note 4: reviewed definitions and examples for Day-25.

> Revision note 6: reviewed definitions and examples for Day-25.

> Revision note 8: reviewed definitions and examples for Day-25.

> Revision note 9: reviewed definitions and examples for Day-25.
