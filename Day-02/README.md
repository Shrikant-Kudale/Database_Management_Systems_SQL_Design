# Day-02 (2025-04-02): Entity-Relationship (ER) Modeling — Entities, Attributes & Relationships

## 1. Theory
- An entity is a distinguishable real-world object; an entity set is a collection of similar entities.
- Attribute kinds: simple, composite, multi-valued, derived (e.g. age from birth date), key.
- Relationship sets have a degree (binary, ternary) and cardinality (1:1, 1:N, M:N).
- Participation can be total (every entity must take part) or partial.

## 2. Notation / formulas
Cardinality ratios: 1:1, 1:N, M:N.  Notation: rectangle = entity, ellipse = attribute, diamond = relationship.

## 3. ER / architecture sketch
```text
[EMPLOYEE]--N-----<WORKS_IN>-----1--[DEPARTMENT]
  emp_id (PK)                         dept_id (PK)
  name                                dept_name
  phone {multi-valued}
  age (derived from dob)
```

## 4. SQL walkthrough (`db_lab.sql`)
Schema and sample data (excerpt):
```sql
DROP TABLE IF EXISTS emp_phone;
DROP TABLE IF EXISTS employee;
DROP TABLE IF EXISTS department;
CREATE TABLE department (dept_id INTEGER PRIMARY KEY, dept_name TEXT NOT NULL UNIQUE);
CREATE TABLE employee (
    emp_id  INTEGER PRIMARY KEY,
    name    TEXT NOT NULL,
    dob     TEXT,                              -- age is DERIVED, so not stored
    dept_id INTEGER REFERENCES department(dept_id)  -- N:1 WORKS_IN
);
-- Multi-valued attribute becomes its own table
CREATE TABLE emp_phone (emp_id INTEGER REFERENCES employee(emp_id), phone TEXT, PRIMARY KEY (emp_id, phone));
INSERT INTO department VALUES (1,'Sales'),(2,'Research');
INSERT INTO employee VALUES (10,'Ravi','1999-05-04',1),(11,'Sana','2001-09-12',2),(12,'Tara','2000-01-30',2);
```
Sample queries:
```sql
-- Derived age (approx years)
SELECT name, CAST((julianday('2025-04-02') - julianday(dob))/365.25 AS INTEGER) AS age FROM employee;

-- Employees per department
SELECT d.dept_name, COUNT(e.emp_id) AS n FROM department d LEFT JOIN employee e ON e.dept_id = d.dept_id GROUP BY d.dept_name;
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

> Revision note 3: reviewed definitions and examples for Day-02.

> Revision note 5: reviewed definitions and examples for Day-02.

> Revision note 7: reviewed definitions and examples for Day-02.
