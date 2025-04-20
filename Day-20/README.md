# Day-20 (2025-04-20): File Organization, Heap/Sorted Files & Primary/Secondary Indexing

## 1. Theory
- Heap file: records appended anywhere; fast insert, slow search (O(n) page scans).
- Sorted file: ordered by a key; binary search costs about log2(B) block accesses.
- Primary index: on the ordering key (sparse); secondary index: on a non-ordering field (dense).
- Blocking factor bf = floor(block size / record size); blocks B = ceil(r / bf).

## 2. Notation / formulas
$bf = \lfloor B/R \rfloor$,  blocks $b = \lceil r/bf \rceil$,  binary search $\approx \lceil \log_2 b \rceil$

## 3. ER / architecture sketch
```text
Index (key -> block ptr)  --->  [Block 1][Block 2][Block 3] ... data file
```

## 4. SQL walkthrough (`db_lab.sql`)
Schema and sample data (excerpt):
```sql
DROP TABLE IF EXISTS records;
DROP TABLE IF EXISTS file_params;
CREATE TABLE records (rec_id INTEGER PRIMARY KEY, name TEXT, city TEXT);
INSERT INTO records VALUES (1,'Asha','Pune'),(2,'Ben','Mumbai'),(3,'Chitra','Pune'),(4,'Dev','Delhi'),(5,'Esha','Pune');
-- Secondary index on a non-key column
CREATE INDEX idx_records_city ON records(city);
-- Block-access cost model parameters
CREATE TABLE file_params (r INTEGER, record_size INTEGER, block_size INTEGER);
INSERT INTO file_params VALUES (30000, 100, 1024);
```
Sample queries:
```sql
-- Blocking factor
SELECT block_size / record_size AS bf FROM file_params;

-- Blocks needed
SELECT (r + (block_size/record_size) - 1) / (block_size/record_size) AS blocks FROM file_params;

-- Index in use
EXPLAIN QUERY PLAN SELECT * FROM records WHERE city = 'Pune';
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

> Revision note 2: reviewed definitions and examples for Day-20.

> Revision note 4: reviewed definitions and examples for Day-20.

> Revision note 5: reviewed definitions and examples for Day-20.

> Revision note 7: reviewed definitions and examples for Day-20.

> Revision note 9: reviewed definitions and examples for Day-20.

> Revision note 10: reviewed definitions and examples for Day-20.
