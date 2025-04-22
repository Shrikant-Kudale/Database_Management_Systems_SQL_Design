# Day-22 (2025-04-22): Query Execution Plans & Basic SQL Optimization (EXPLAIN QUERY PLAN)

## 1. Theory
- The optimizer chooses between table scans and index searches using cost estimates.
- EXPLAIN QUERY PLAN shows SCAN (full table) vs SEARCH ... USING INDEX.
- Push selections early, avoid SELECT *, index join and filter columns.
- Functions on indexed columns (e.g. lower(col)) can prevent index use.

## 2. Notation / formulas
Optimization rule: $\sigma_p(R \bowtie S) \equiv \sigma_p(R) \bowtie S$ when $p$ uses only attributes of $R$.

## 3. ER / architecture sketch
```text
Parse -> Rewrite -> Plan (choose indexes/join order) -> Execute
```

## 4. SQL walkthrough (`db_lab.sql`)
Schema and sample data (excerpt):
```sql
DROP TABLE IF EXISTS big_orders;
CREATE TABLE big_orders (order_id INTEGER PRIMARY KEY, customer TEXT, amount REAL, order_date TEXT);
INSERT INTO big_orders VALUES (1,'Asha',250,'2025-04-01'),(2,'Ben',90,'2025-04-02'),(3,'Asha',410,'2025-04-03'),(4,'Chitra',75,'2025-04-03'),(5,'Dev',320,'2025-04-04');
-- No index yet: expect a SCAN
-- CREATE INDEX idx_big_customer ON big_orders(customer);   (run in Python after plan 1)
```
Sample queries:
```sql
-- Plan before index
EXPLAIN QUERY PLAN SELECT * FROM big_orders WHERE customer = 'Asha';

-- Create index
CREATE INDEX idx_big_customer ON big_orders(customer);

-- Plan after index
EXPLAIN QUERY PLAN SELECT * FROM big_orders WHERE customer = 'Asha';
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

> Revision note 2: reviewed definitions and examples for Day-22.

> Revision note 4: reviewed definitions and examples for Day-22.

> Revision note 6: reviewed definitions and examples for Day-22.

> Revision note 8: reviewed definitions and examples for Day-22.

> Revision note 9: reviewed definitions and examples for Day-22.
