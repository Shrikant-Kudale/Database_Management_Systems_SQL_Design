# Day-17 (2025-04-17): Transitive Dependencies & Third Normal Form (3NF) Decomposition

## 1. Theory
- Transitive dependency: key -> A and A -> B with A not a key, so key -> B indirectly.
- 3NF: for every FD X -> A, X is a super key or A is a prime attribute.
- Decompose by moving the A -> B dependency into its own relation.
- 3NF decomposition can always be lossless and dependency preserving.

## 2. Notation / formulas
$emp \to dept$, $dept \to dept\_head$  =>  $emp \to dept\_head$ is transitive.  Split: $R_1(emp,dept)$, $R_2(dept,dept\_head)$

## 3. ER / architecture sketch
```text
EMP(emp, dept, head)  ==>  EMP(emp, dept) + DEPT(dept, head)
```

## 4. SQL walkthrough (`db_lab.sql`)
Schema and sample data (excerpt):
```sql
DROP TABLE IF EXISTS emp_flat;
DROP TABLE IF EXISTS emp_3nf;
DROP TABLE IF EXISTS dept_3nf;
-- Not in 3NF: head depends on dept, dept depends on emp
CREATE TABLE emp_flat (emp INTEGER PRIMARY KEY, ename TEXT, dept TEXT, head TEXT);
INSERT INTO emp_flat VALUES (1,'Ravi','Sales','Mehta'),(2,'Sana','Sales','Mehta'),(3,'Tara','R&D','Nair');
-- 3NF decomposition
CREATE TABLE dept_3nf (dept TEXT PRIMARY KEY, head TEXT NOT NULL);
CREATE TABLE emp_3nf (emp INTEGER PRIMARY KEY, ename TEXT, dept TEXT REFERENCES dept_3nf(dept));
INSERT INTO dept_3nf SELECT DISTINCT dept, head FROM emp_flat;
INSERT INTO emp_3nf SELECT emp, ename, dept FROM emp_flat;
-- Now a head change touches exactly one row:
UPDATE dept_3nf SET head = 'Mehta-Rao' WHERE dept = 'Sales';
```
Sample queries:
```sql
-- Rejoin
SELECT e.ename, e.dept, d.head FROM emp_3nf e JOIN dept_3nf d ON d.dept = e.dept ORDER BY e.emp;

-- Dept table
SELECT * FROM dept_3nf;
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

> Revision note 2: reviewed definitions and examples for Day-17.

> Revision note 4: reviewed definitions and examples for Day-17.

> Revision note 6: reviewed definitions and examples for Day-17.

> Revision note 8: reviewed definitions and examples for Day-17.
