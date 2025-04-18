# Day-18 (2025-04-18): Boyce-Codd Normal Form (BCNF) & Lossless-Join Property

## 1. Theory
- BCNF: for every non-trivial FD X -> Y, X must be a super key.
- BCNF is stricter than 3NF; it may lose dependency preservation.
- Lossless join: R1 natural-join R2 = R, which holds if R1 ∩ R2 is a key of R1 or R2.
- Decompose using the violating FD: R(X,Y,rest) -> R1(X,Y) and R2(X,rest).

## 2. Notation / formulas
Lossless test: $R_1 \cap R_2 \to R_1$ or $R_1 \cap R_2 \to R_2$.  Example: $R(student,course,teacher)$, $teacher \to course$

## 3. ER / architecture sketch
```text
TEACH(student, course, teacher), teacher -> course (teacher not a key)
 ==> TEACHES(teacher, course) + TAKES(student, teacher)
```

## 4. SQL walkthrough (`db_lab.sql`)
Schema and sample data (excerpt):
```sql
DROP TABLE IF EXISTS teach_flat;
DROP TABLE IF EXISTS teaches;
DROP TABLE IF EXISTS takes;
-- Candidate keys: (student, course) and (student, teacher); teacher -> course violates BCNF
CREATE TABLE teach_flat (student TEXT, course TEXT, teacher TEXT, PRIMARY KEY (student, course));
INSERT INTO teach_flat VALUES ('Asha','DB','Rao'),('Ben','DB','Rao'),('Asha','OS','Iyer'),('Chitra','OS','Iyer');
-- BCNF decomposition on teacher -> course
CREATE TABLE teaches (teacher TEXT PRIMARY KEY, course TEXT NOT NULL);
CREATE TABLE takes (student TEXT, teacher TEXT REFERENCES teaches(teacher), PRIMARY KEY (student, teacher));
INSERT INTO teaches SELECT DISTINCT teacher, course FROM teach_flat;
INSERT INTO takes SELECT student, teacher FROM teach_flat;
-- Lossless check: the join below must return the same rows as teach_flat
```
Sample queries:
```sql
-- Original rows
SELECT student, course, teacher FROM teach_flat ORDER BY 1,2;

-- Join of decomposition
SELECT t.student, h.course, h.teacher FROM takes t JOIN teaches h ON h.teacher = t.teacher ORDER BY 1,2;

-- Row-count equality
SELECT (SELECT COUNT(*) FROM teach_flat) AS orig, (SELECT COUNT(*) FROM takes t JOIN teaches h ON h.teacher=t.teacher) AS rejoined;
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

> Revision note 2: reviewed definitions and examples for Day-18.

> Revision note 4: reviewed definitions and examples for Day-18.

> Revision note 5: reviewed definitions and examples for Day-18.

> Revision note 7: reviewed definitions and examples for Day-18.

> Revision note 9: reviewed definitions and examples for Day-18.

> Revision note 10: reviewed definitions and examples for Day-18.
