# Day-05 (2025-04-05): Keys in RDBMS — Super, Candidate, Primary, Alternate & Foreign Keys

## 1. Theory
- Super key: any attribute set that uniquely identifies tuples.
- Candidate key: a minimal super key.  Primary key: the chosen candidate key (no NULLs).
- Alternate keys: remaining candidate keys, enforced with UNIQUE.
- Foreign key: attributes referencing a candidate key of another relation (referential integrity).

## 2. Notation / formulas
$K$ is a super key of $R$ iff $K^+ = R$.  Candidate key: super key with no proper subset that is a super key.

## 3. ER / architecture sketch
```text
PASSPORT_HOLDER(person_id PK, passport_no UNIQUE, email UNIQUE, name)
super keys: {person_id}, {passport_no}, {person_id,name}, ...
candidate keys: {person_id}, {passport_no}, {email}
```

## 4. SQL walkthrough (`db_lab.sql`)
Schema and sample data (excerpt):
```sql
PRAGMA foreign_keys = ON;
DROP TABLE IF EXISTS visa;
DROP TABLE IF EXISTS person_keys;
CREATE TABLE person_keys (
    person_id   INTEGER PRIMARY KEY,   -- primary key
    passport_no TEXT NOT NULL UNIQUE,  -- alternate (candidate) key
    email       TEXT NOT NULL UNIQUE,  -- alternate (candidate) key
    name        TEXT NOT NULL
);
CREATE TABLE visa (
    visa_id   INTEGER PRIMARY KEY,
    person_id INTEGER NOT NULL REFERENCES person_keys(person_id) ON DELETE RESTRICT,
    country   TEXT
);
```
Sample queries:
```sql
-- Is name unique here?
SELECT COUNT(*) AS total, COUNT(DISTINCT name) AS distinct_names FROM person_keys;

-- FK join
SELECT p.name, v.country FROM person_keys p JOIN visa v ON v.person_id = p.person_id;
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

> Revision note 2: reviewed definitions and examples for Day-05.

> Revision note 4: reviewed definitions and examples for Day-05.

> Revision note 6: reviewed definitions and examples for Day-05.

> Revision note 8: reviewed definitions and examples for Day-05.
