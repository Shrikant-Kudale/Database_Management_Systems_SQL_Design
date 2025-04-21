# Day-21 (2025-04-21): B-Tree & B+ Tree Indexing Internals and Fan-Out Height Calculations

## 1. Theory
- B-tree nodes keep keys and data pointers; B+ tree stores data only in linked leaves.
- Fan-out p: max child pointers per node; node size limits p.
- Height h satisfies roughly p^h >= number of keys, so h = ceil(log_p(N)).
- B+ leaf links make range scans efficient.

## 2. Notation / formulas
$p \cdot P + (p-1)\cdot K \le B$,  height $h = \lceil \log_p N \rceil$

## 3. ER / architecture sketch
```text
        [ 20 | 40 ]
       /     |      \
 [5 10] -> [25 30] -> [45 50]   (B+ leaves linked)
```

## 4. SQL walkthrough (`db_lab.sql`)
Schema and sample data (excerpt):
```sql
DROP TABLE IF EXISTS btree_params;
CREATE TABLE btree_params (block_size INTEGER, key_size INTEGER, ptr_size INTEGER, n_keys INTEGER);
INSERT INTO btree_params VALUES (4096, 8, 8, 10000000);
-- Fan-out from p*ptr + (p-1)*key <= block  =>  p = floor((block + key) / (ptr + key))
-- Height (computed in the Python demo) = ceil(log(n_keys) / log(p))
```
Sample queries:
```sql
-- Fan-out p
SELECT (block_size + key_size) / (ptr_size + key_size) AS fanout FROM btree_params;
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

> Revision note 2: reviewed definitions and examples for Day-21.

> Revision note 4: reviewed definitions and examples for Day-21.

> Revision note 6: reviewed definitions and examples for Day-21.

> Revision note 8: reviewed definitions and examples for Day-21.

> Revision note 9: reviewed definitions and examples for Day-21.
