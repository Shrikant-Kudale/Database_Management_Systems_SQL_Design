# Day-27 (2025-04-27): Deadlock Handling in Databases — Wait-For Graphs, Wait-Die & Wound-Wait

## 1. Theory
- Deadlock: transactions wait for each other in a cycle.
- Detection: build a wait-for graph; a cycle means deadlock; abort a victim.
- Wait-Die (non-preemptive): older waits for younger; younger requesting from older dies.
- Wound-Wait (preemptive): older wounds (aborts) younger; younger waits for older.

## 2. Notation / formulas
Wait-for edge $T_i \to T_j$: $T_i$ waits for a lock held by $T_j$.  Timestamps: smaller TS = older.

## 3. ER / architecture sketch
```text
T1 --waits--> T2
 ^               |
 +----waits------+   cycle => deadlock
```

## 4. SQL walkthrough (`db_lab.sql`)
Schema and sample data (excerpt):
```sql
DROP TABLE IF EXISTS wait_for;
DROP TABLE IF EXISTS txn_ts;
CREATE TABLE txn_ts (txn TEXT PRIMARY KEY, ts INTEGER);
INSERT INTO txn_ts VALUES ('T1',10),('T2',20),('T3',30);
CREATE TABLE wait_for (waiter TEXT, holder TEXT);
INSERT INTO wait_for VALUES ('T1','T2'),('T2','T3'),('T3','T1');
-- Wait-Die: older requester waits; younger requester dies
-- Wound-Wait: older requester wounds holder; younger requester waits
```
Sample queries:
```sql
-- Wait-Die decisions
SELECT w.waiter, w.holder, CASE WHEN a.ts < b.ts THEN 'WAIT' ELSE 'DIE' END AS wait_die FROM wait_for w JOIN txn_ts a ON a.txn = w.waiter JOIN txn_ts b ON b.txn = w.holder;

-- Wound-Wait decisions
SELECT w.waiter, w.holder, CASE WHEN a.ts < b.ts THEN 'WOUND holder' ELSE 'WAIT' END AS wound_wait FROM wait_for w JOIN txn_ts a ON a.txn = w.waiter JOIN txn_ts b ON b.txn = w.holder;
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

> Revision note 2: reviewed definitions and examples for Day-27.

> Revision note 4: reviewed definitions and examples for Day-27.

> Revision note 6: reviewed definitions and examples for Day-27.

> Revision note 8: reviewed definitions and examples for Day-27.
