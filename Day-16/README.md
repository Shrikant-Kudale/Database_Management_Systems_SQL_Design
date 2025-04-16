# Day-16 (2025-04-16): Partial Dependencies & Second Normal Form (2NF) Decomposition

## 1. Theory
- A partial dependency: a non-prime attribute depends on part of a composite candidate key.
- 2NF = 1NF + no partial dependencies.
- Decompose so each non-key attribute depends on the whole key.
- Decomposition should be lossless (natural join restores the original).

## 2. Notation / formulas
R(sid,cid,sname,grade), key (sid,cid): $sid \to sname$ is partial.  Decompose: $R_1(sid,sname)$, $R_2(sid,cid,grade)$

## 3. ER / architecture sketch
```text
ENROLL_FLAT(sid,cid | sname, grade)
   sid -> sname  (partial)  ==>  STUDENT(sid,sname) + ENROLL(sid,cid,grade)
```

## 4. SQL walkthrough (`db_lab.sql`)
Schema and sample data (excerpt):
```sql
DROP TABLE IF EXISTS enroll_flat;
DROP TABLE IF EXISTS enroll_2nf;
DROP TABLE IF EXISTS student_2nf;
-- Not in 2NF: sname depends only on sid (part of the key)
CREATE TABLE enroll_flat (sid INTEGER, cid TEXT, sname TEXT, grade TEXT, PRIMARY KEY (sid, cid));
INSERT INTO enroll_flat VALUES (1,'DB101','Asha','A'),(1,'OS101','Asha','B'),(2,'DB101','Ben','B');
-- 2NF decomposition
CREATE TABLE student_2nf (sid INTEGER PRIMARY KEY, sname TEXT NOT NULL);
CREATE TABLE enroll_2nf (sid INTEGER REFERENCES student_2nf(sid), cid TEXT, grade TEXT, PRIMARY KEY (sid, cid));
INSERT INTO student_2nf SELECT DISTINCT sid, sname FROM enroll_flat;
INSERT INTO enroll_2nf SELECT sid, cid, grade FROM enroll_flat;
```
Sample queries:
```sql
-- Original
SELECT * FROM enroll_flat ORDER BY sid, cid;

-- Lossless rejoin
SELECT e.sid, e.cid, s.sname, e.grade FROM enroll_2nf e JOIN student_2nf s ON s.sid = e.sid ORDER BY e.sid, e.cid;

-- Redundancy removed
SELECT COUNT(*) AS student_rows FROM student_2nf;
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

> Revision note 2: reviewed definitions and examples for Day-16.

> Revision note 4: reviewed definitions and examples for Day-16.

> Revision note 5: reviewed definitions and examples for Day-16.

> Revision note 7: reviewed definitions and examples for Day-16.

> Revision note 9: reviewed definitions and examples for Day-16.

> Revision note 10: reviewed definitions and examples for Day-16.
