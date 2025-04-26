# Day-26 (2025-04-26): Lock-Based Concurrency Control — Shared/Exclusive Locks & Two-Phase Locking (2PL)

## 1. Theory
- Shared (S) lock for reading, exclusive (X) lock for writing.
- Compatibility: S-S allowed; S-X and X-X conflict.
- 2PL: growing phase (acquire locks only) then shrinking phase (release only) guarantees conflict serializability.
- Strict 2PL holds X locks until commit, avoiding cascading aborts.

## 2. Notation / formulas
Lock compatibility: S/S = yes, S/X = no, X/X = no.  2PL: lock point separates growing and shrinking phases.

## 3. ER / architecture sketch
```text
locks held
  ^    /\
  |   /  \       <- growing | shrinking
  +--/----\---> time
```

## 4. SQL walkthrough (`db_lab.sql`)
Schema and sample data (excerpt):
```sql
DROP TABLE IF EXISTS lock_compat;
DROP TABLE IF EXISTS lock_table;
CREATE TABLE lock_compat (held TEXT, requested TEXT, compatible INTEGER, PRIMARY KEY (held, requested));
INSERT INTO lock_compat VALUES ('S','S',1),('S','X',0),('X','S',0),('X','X',0);
CREATE TABLE lock_table (item TEXT, txn TEXT, mode TEXT CHECK (mode IN ('S','X')), PRIMARY KEY (item, txn));
INSERT INTO lock_table VALUES ('A','T1','S'),('A','T2','S'),('B','T1','X');
-- Can T3 get an X lock on A?  Check every held lock for compatibility.
```
Sample queries:
```sql
-- T3 requests X on A: conflicts
SELECT l.txn, l.mode, c.compatible FROM lock_table l JOIN lock_compat c ON c.held = l.mode AND c.requested = 'X' WHERE l.item = 'A';

-- Holders of B
SELECT * FROM lock_table WHERE item = 'B';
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

> Revision note 2: reviewed definitions and examples for Day-26.

> Revision note 4: reviewed definitions and examples for Day-26.

> Revision note 5: reviewed definitions and examples for Day-26.

> Revision note 7: reviewed definitions and examples for Day-26.

> Revision note 9: reviewed definitions and examples for Day-26.

> Revision note 10: reviewed definitions and examples for Day-26.
