# Day-03 (2025-04-03): Extended ER Features — Weak Entities, Generalization & Specialization

## 1. Theory
- A weak entity has no key of its own; it is identified by its owner plus a partial key (discriminator).
- Specialization splits an entity set into subclasses; generalization merges subclasses into a superclass.
- Constraints: disjoint vs overlapping, total vs partial.
- Relational mapping: weak entity PK = owner PK + partial key; subclasses reference the superclass key.

## 2. Notation / formulas
Weak entity PK = (owner_key, partial_key).  ISA hierarchy: PERSON <- STUDENT | EMPLOYEE.

## 3. ER / architecture sketch
```text
[EMPLOYEE]==1--<<HAS>>--N==[[DEPENDENT]]   (double lines = identifying)
   emp_id PK                    dep_name (partial key)
        ^
      (ISA)  PERSON -> EMPLOYEE | STUDENT (disjoint, partial)
```

## 4. SQL walkthrough (`db_lab.sql`)
Schema and sample data (excerpt):
```sql
DROP TABLE IF EXISTS dependent;
DROP TABLE IF EXISTS student_sub;
DROP TABLE IF EXISTS employee_sub;
DROP TABLE IF EXISTS person;
CREATE TABLE person (pid INTEGER PRIMARY KEY, name TEXT NOT NULL, kind TEXT CHECK (kind IN ('E','S')));
-- Subclass tables share the superclass key (specialization)
CREATE TABLE employee_sub (pid INTEGER PRIMARY KEY REFERENCES person(pid), salary REAL);
CREATE TABLE student_sub  (pid INTEGER PRIMARY KEY REFERENCES person(pid), cgpa REAL);
-- Weak entity: PK = owner key + partial key
CREATE TABLE dependent (
    pid      INTEGER REFERENCES employee_sub(pid) ON DELETE CASCADE,
    dep_name TEXT,
    relation TEXT,
    PRIMARY KEY (pid, dep_name)
```
Sample queries:
```sql
-- Employees with dependents
SELECT p.name, d.dep_name, d.relation FROM person p JOIN dependent d ON d.pid = p.pid;

-- Generalization query
SELECT p.name, p.kind FROM person p ORDER BY p.pid;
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

> Revision note 2: reviewed definitions and examples for Day-03.

> Revision note 4: reviewed definitions and examples for Day-03.

> Revision note 6: reviewed definitions and examples for Day-03.

> Revision note 8: reviewed definitions and examples for Day-03.
