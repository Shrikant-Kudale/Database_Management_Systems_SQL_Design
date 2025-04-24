# Day-24 (2025-04-24): Transaction Schedules, Serializability & Precedence Graphs

## 1. Theory
- A schedule interleaves operations of several transactions.
- Conflicting operations: same item, different transactions, at least one write.
- Conflict serializable iff the precedence graph is acyclic.
- Equivalent serial order = topological order of the graph.

## 2. Notation / formulas
Edge $T_i \to T_j$ if an operation of $T_i$ conflicts with and precedes one of $T_j$.  Serializable $\iff$ no cycle.

## 3. ER / architecture sketch
```text
S: R1(X) W1(X) R2(X) W2(X)   edges: T1 -> T2   (acyclic => serializable as T1,T2)
```

## 4. SQL walkthrough (`db_lab.sql`)
Schema and sample data (excerpt):
```sql
DROP TABLE IF EXISTS schedule;
CREATE TABLE schedule (step INTEGER PRIMARY KEY, txn TEXT, op TEXT CHECK (op IN ('R','W')), item TEXT);
INSERT INTO schedule VALUES (1,'T1','R','X'),(2,'T2','R','X'),(3,'T1','W','X'),(4,'T2','W','X'),(5,'T1','R','Y'),(6,'T2','W','Y');
-- Conflicting pairs: same item, different txns, at least one write, ordered by step
```
Sample queries:
```sql
-- Conflict edges Ti -> Tj
SELECT DISTINCT a.txn AS frm, b.txn AS tto FROM schedule a JOIN schedule b ON a.item = b.item AND a.txn <> b.txn AND a.step < b.step AND (a.op = 'W' OR b.op = 'W');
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

> Revision note 2: reviewed definitions and examples for Day-24.

> Revision note 4: reviewed definitions and examples for Day-24.

> Revision note 6: reviewed definitions and examples for Day-24.

> Revision note 8: reviewed definitions and examples for Day-24.
