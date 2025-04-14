# Day-14 (2025-04-14): Functional Dependencies & Armstrong's Axioms (Attribute Closure $X^+$)

## 1. Theory
- X -> Y holds if equal X values always imply equal Y values.
- Armstrong's axioms: reflexivity, augmentation, transitivity (sound and complete).
- Derived rules: union, decomposition, pseudo-transitivity.
- Closure X+ is the set of attributes determined by X; X is a super key if X+ = R.

## 2. Notation / formulas
If $Y \subseteq X$ then $X \to Y$.  $X \to Y \Rightarrow XZ \to YZ$.  $X \to Y, Y \to Z \Rightarrow X \to Z$.  Closure: $X^+$

## 3. ER / architecture sketch
```text
R(A,B,C,D) with F = {A->B, B->C, C->D}
{A}+ = {A,B,C,D}  => A is a candidate key
```

## 4. SQL walkthrough (`db_lab.sql`)
Schema and sample data (excerpt):
```sql
DROP TABLE IF EXISTS r_rel;
CREATE TABLE r_rel (a INTEGER, b INTEGER, c INTEGER, d INTEGER);
INSERT INTO r_rel VALUES (1,10,100,1000),(2,10,100,1000),(3,20,200,2000),(4,20,200,2000);
-- Empirically test a dependency X -> Y: no X group may have two distinct Y values.
-- A -> B holds when this returns zero rows:
--   SELECT a FROM r_rel GROUP BY a HAVING COUNT(DISTINCT b) > 1;
DROP TABLE IF EXISTS fd;
CREATE TABLE fd (lhs TEXT, rhs TEXT);
INSERT INTO fd VALUES ('A','B'),('B','C'),('C','D');
```
Sample queries:
```sql
-- A->B violations (expect none)
SELECT a FROM r_rel GROUP BY a HAVING COUNT(DISTINCT b) > 1;

-- B->A violations (expect rows)
SELECT b FROM r_rel GROUP BY b HAVING COUNT(DISTINCT a) > 1;

-- Stored FD set
SELECT * FROM fd;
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

> Revision note 2: reviewed definitions and examples for Day-14.

> Revision note 4: reviewed definitions and examples for Day-14.

> Revision note 5: reviewed definitions and examples for Day-14.

> Revision note 7: reviewed definitions and examples for Day-14.

> Revision note 9: reviewed definitions and examples for Day-14.

> Revision note 10: reviewed definitions and examples for Day-14.
