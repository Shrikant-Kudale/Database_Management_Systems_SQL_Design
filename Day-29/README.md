# Day-29 (2025-04-29): Introduction to NoSQL Databases — Document, Key-Value & CAP Theorem

## 1. Theory
- NoSQL families: key-value, document, column-family, graph.
- Schema flexibility and horizontal scaling versus weaker joins and transactions.
- CAP theorem: under a network partition choose consistency (CP) or availability (AP).
- BASE: Basically Available, Soft state, Eventually consistent.

## 2. Notation / formulas
CAP: pick two of Consistency, Availability, Partition tolerance (P is unavoidable in distributed systems).

## 3. ER / architecture sketch
```text
KEY-VALUE: user:42 -> "blob"      DOCUMENT: {"_id":42,"name":"Asha","skills":["sql","py"]}
```

## 4. SQL walkthrough (`db_lab.sql`)
Schema and sample data (excerpt):
```sql
DROP TABLE IF EXISTS kv_store;
DROP TABLE IF EXISTS docs;
-- Key-value store: one key, one opaque value
CREATE TABLE kv_store (k TEXT PRIMARY KEY, v TEXT);
INSERT INTO kv_store VALUES ('user:1','Asha'),('user:2','Ben'),('session:9','active');
-- Document store emulation: JSON text per row (requires SQLite JSON1, bundled in modern builds)
CREATE TABLE docs (id INTEGER PRIMARY KEY, body TEXT NOT NULL CHECK (json_valid(body)));
INSERT INTO docs (body) VALUES
 ('{"name":"Asha","skills":["sql","python"],"city":"Pune"}'),
 ('{"name":"Ben","skills":["java"],"city":"Mumbai"}'),
 ('{"name":"Chitra","skills":["sql"],"extra":{"github":"chitra"}}');
-- Schema-less: documents may have different fields
```
Sample queries:
```sql
-- Key-value lookup
SELECT v FROM kv_store WHERE k = 'user:1';

-- Document field query
SELECT json_extract(body,'$.name') AS name FROM docs WHERE json_extract(body,'$.city') = 'Pune';

-- Prefix scan
SELECT k FROM kv_store WHERE k LIKE 'user:%';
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

> Revision note 2: reviewed definitions and examples for Day-29.

> Revision note 4: reviewed definitions and examples for Day-29.

> Revision note 6: reviewed definitions and examples for Day-29.

> Revision note 8: reviewed definitions and examples for Day-29.

> Revision note 9: reviewed definitions and examples for Day-29.
