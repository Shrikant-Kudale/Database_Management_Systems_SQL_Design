# Day-15 (2025-04-15): Update, Insertion & Deletion Anomalies and First Normal Form (1NF)

## 1. Theory
- Redundancy causes update, insertion and deletion anomalies.
- 1NF: every attribute holds atomic values; no repeating groups or multi-valued cells.
- Fix: split multi-valued data into rows or a separate table.
- Anomalies motivate the higher normal forms.

## 2. Notation / formulas
1NF: every attribute domain is atomic.  Unnormalized: Phones = {p1,p2}  ->  one row per phone.

## 3. ER / architecture sketch
```text
BEFORE: (sid, name, 'p1,p2')     AFTER: (sid,name)  +  (sid,phone)
```

## 4. SQL walkthrough (`db_lab.sql`)
Schema and sample data (excerpt):
```sql
DROP TABLE IF EXISTS stud_unf;
DROP TABLE IF EXISTS stud_phone;
DROP TABLE IF EXISTS stud_1nf;
-- Violates 1NF: comma-separated multi-valued attribute
CREATE TABLE stud_unf (sid INTEGER, name TEXT, phones TEXT);
INSERT INTO stud_unf VALUES (1,'Asha','98220,98221'),(2,'Ben','98230');
-- Anomaly demo: repeating dept info in a denormalized table
DROP TABLE IF EXISTS stud_dept_flat;
CREATE TABLE stud_dept_flat (sid INTEGER, name TEXT, dept TEXT, dept_head TEXT);
INSERT INTO stud_dept_flat VALUES (1,'Asha','CS','Dr. Rao'),(2,'Ben','CS','Dr. Rao'),(3,'Chitra','EE','Dr. Sen');
-- Update anomaly: changing the CS head in only one row creates inconsistency
-- Insertion anomaly: cannot add a department with no students
-- Deletion anomaly: deleting Chitra loses the fact that Dr. Sen heads EE
-- 1NF repair
```
Sample queries:
```sql
-- Unnormalized
SELECT * FROM stud_unf;

-- After 1NF
SELECT s.name, p.phone FROM stud_1nf s JOIN stud_phone p ON p.sid = s.sid;

-- Redundancy
SELECT dept, dept_head, COUNT(*) AS copies FROM stud_dept_flat GROUP BY dept, dept_head;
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

> Revision note 3: reviewed definitions and examples for Day-15.

> Revision note 5: reviewed definitions and examples for Day-15.

> Revision note 7: reviewed definitions and examples for Day-15.
