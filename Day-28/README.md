# Day-28 (2025-04-28): Database Recovery — Write-Ahead Logging (WAL), Checkpoints & Shadow Paging

## 1. Theory
- Failures: transaction, system crash, media failure.
- WAL rule: log records reach stable storage before the data page they describe.
- Recovery: REDO committed work, UNDO uncommitted work; checkpoints limit how far back to scan.
- Shadow paging keeps old and new page tables and switches on commit (no log needed).

## 2. Notation / formulas
Log record: $\langle T_i, X, old, new \rangle$.  REDO if $\langle T_i, COMMIT\rangle$ in log, else UNDO.

## 3. ER / architecture sketch
```text
LOG: <T1,start> <T1,A,100,150> <T1,commit> <T2,start> <T2,B,5,9> CRASH
REDO T1, UNDO T2
```

## 4. SQL walkthrough (`db_lab.sql`)
Schema and sample data (excerpt):
```sql
DROP TABLE IF EXISTS wal_log;
DROP TABLE IF EXISTS data_page;
CREATE TABLE data_page (item TEXT PRIMARY KEY, value INTEGER);
INSERT INTO data_page VALUES ('A',100),('B',5);
CREATE TABLE wal_log (lsn INTEGER PRIMARY KEY, txn TEXT, kind TEXT, item TEXT, old_val INTEGER, new_val INTEGER);
INSERT INTO wal_log VALUES
 (1,'T1','START',NULL,NULL,NULL),
 (2,'T1','UPDATE','A',100,150),
 (3,'T1','COMMIT',NULL,NULL,NULL),
 (4,'T2','START',NULL,NULL,NULL),
 (5,'T2','UPDATE','B',5,9);
-- Crash after LSN 5: T1 committed (REDO), T2 not (UNDO)
```
Sample queries:
```sql
-- Committed transactions (REDO)
SELECT DISTINCT txn FROM wal_log WHERE kind = 'COMMIT';

-- Uncommitted updates (UNDO)
SELECT txn, item, old_val FROM wal_log WHERE kind = 'UPDATE' AND txn NOT IN (SELECT txn FROM wal_log WHERE kind = 'COMMIT');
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

> Revision note 2: reviewed definitions and examples for Day-28.

> Revision note 4: reviewed definitions and examples for Day-28.

> Revision note 6: reviewed definitions and examples for Day-28.

> Revision note 8: reviewed definitions and examples for Day-28.
