# Day-01 (2025-04-01): File Systems vs. DBMS, Three-Schema Architecture & Data Independence

## 1. Theory
- A file system stores raw files; each application defines its own format, causing redundancy and inconsistency.
- A DBMS adds a catalog, query language, constraints, concurrency control and recovery on top of stored data.
- Three-schema architecture: external (views) -> conceptual (logical schema) -> internal (physical storage).
- Logical data independence: change the conceptual schema without breaking external views.
- Physical data independence: change storage/indexes without changing the conceptual schema.

## 2. Notation / formulas
External level (views)  <->  Conceptual level (tables)  <->  Internal level (files, indexes)

## 3. ER / architecture sketch
```text
  USER VIEW 1   USER VIEW 2      <- external schema
        \        /
     CONCEPTUAL SCHEMA            <- tables, keys, constraints
            |
     INTERNAL SCHEMA              <- pages, B+ trees, files
```

## 4. SQL walkthrough (`db_lab.sql`)
Schema and sample data (excerpt):
```sql
DROP TABLE IF EXISTS flat_orders;
DROP VIEW IF EXISTS v_order_summary;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customer;
-- File-system style: customer data repeated in every record (redundancy)
CREATE TABLE flat_orders (order_id INTEGER, cust_name TEXT, cust_city TEXT, item TEXT, qty INTEGER);
INSERT INTO flat_orders VALUES (1,'Asha','Pune','Pen',10),(2,'Asha','Pune','Book',2),(3,'Ben','Mumbai','Pen',5);
-- DBMS style: customer stored once, referenced by key
CREATE TABLE customer (cust_id INTEGER PRIMARY KEY, name TEXT NOT NULL, city TEXT);
CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    cust_id  INTEGER NOT NULL REFERENCES customer(cust_id),
    item     TEXT, qty INTEGER CHECK (qty > 0)
);
```
Sample queries:
```sql
-- Flat file rows (redundant city)
SELECT * FROM flat_orders;

-- External view
SELECT * FROM v_order_summary;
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

> Revision note 4: reviewed definitions and examples for Day-01.

> Revision note 7: reviewed definitions and examples for Day-01.

> Revision note 10: reviewed definitions and examples for Day-01.
