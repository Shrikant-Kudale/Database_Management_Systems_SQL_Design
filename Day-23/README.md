# Day-23 (2025-04-23): Transaction Management & ACID Properties (Atomicity, Consistency, Isolation, Durability)

## 1. Theory
- A transaction is a logical unit of work: BEGIN ... COMMIT or ROLLBACK.
- Atomicity: all or nothing.  Consistency: constraints hold before and after.
- Isolation: concurrent transactions behave as if serial.  Durability: committed data survives crashes.
- Transaction states: active, partially committed, committed, failed, aborted.

## 2. Notation / formulas
States: ACTIVE -> PARTIALLY COMMITTED -> COMMITTED  |  ACTIVE -> FAILED -> ABORTED

## 3. ER / architecture sketch
```text
T1: BEGIN -> debit A -> credit B -> COMMIT
                 (error here => ROLLBACK, A unchanged)
```

## 4. SQL walkthrough (`db_lab.sql`)
Schema and sample data (excerpt):
```sql
DROP TABLE IF EXISTS account;
CREATE TABLE account (acc_id INTEGER PRIMARY KEY, owner TEXT, balance REAL CHECK (balance >= 0));
INSERT INTO account VALUES (1,'Asha',1000),(2,'Ben',500);
-- Atomic transfer of 200 from Asha to Ben (run as one transaction):
-- BEGIN;
--   UPDATE account SET balance = balance - 200 WHERE acc_id = 1;
--   UPDATE account SET balance = balance + 200 WHERE acc_id = 2;
-- COMMIT;
-- The CHECK constraint (consistency) makes an overdraft fail and the transaction roll back.
```
Sample queries:
```sql
-- Balances
SELECT * FROM account;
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

> Revision note 2: reviewed definitions and examples for Day-23.

> Revision note 4: reviewed definitions and examples for Day-23.

> Revision note 6: reviewed definitions and examples for Day-23.

> Revision note 8: reviewed definitions and examples for Day-23.
