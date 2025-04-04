# Day-04 (2025-04-04): Converting ER Diagrams into Relational Database Schemas

## 1. Theory
- Strong entity -> table; simple attributes -> columns; key attribute -> primary key.
- 1:N relationship -> foreign key on the N side.
- M:N relationship -> separate junction table with a composite key.
- 1:1 relationship -> foreign key on either side (prefer the total-participation side) with UNIQUE.

## 2. Notation / formulas
Mapping rules: 1:N => FK on N side; M:N => new relation R(K1, K2, attrs); 1:1 => FK + UNIQUE.

## 3. ER / architecture sketch
```text
[AUTHOR]--M---<WRITES>---N--[BOOK]--N---<PUBLISHED_BY>---1--[PUBLISHER]
   author_id                  isbn                      pub_id
[PUBLISHER]--1--<HAS>--1--[CONTACT]
```

## 4. SQL walkthrough (`db_lab.sql`)
Schema and sample data (excerpt):
```sql
DROP TABLE IF EXISTS writes;
DROP TABLE IF EXISTS book;
DROP TABLE IF EXISTS author;
DROP TABLE IF EXISTS contact;
DROP TABLE IF EXISTS publisher;
CREATE TABLE publisher (pub_id INTEGER PRIMARY KEY, pub_name TEXT NOT NULL);
-- 1:1 mapping: FK + UNIQUE
CREATE TABLE contact (contact_id INTEGER PRIMARY KEY, pub_id INTEGER UNIQUE REFERENCES publisher(pub_id), email TEXT);
-- 1:N mapping: FK on the N side (book)
CREATE TABLE book (isbn TEXT PRIMARY KEY, title TEXT NOT NULL, pub_id INTEGER REFERENCES publisher(pub_id));
CREATE TABLE author (author_id INTEGER PRIMARY KEY, name TEXT NOT NULL);
-- M:N mapping: junction table with composite key
CREATE TABLE writes (author_id INTEGER REFERENCES author(author_id), isbn TEXT REFERENCES book(isbn), PRIMARY KEY (author_id, isbn));
INSERT INTO publisher VALUES (1,'Orbit Press'),(2,'Delta Books');
```
Sample queries:
```sql
-- Books with authors
SELECT b.title, a.name FROM book b JOIN writes w ON w.isbn = b.isbn JOIN author a ON a.author_id = w.author_id ORDER BY b.title;

-- Publisher contact (1:1)
SELECT p.pub_name, c.email FROM publisher p JOIN contact c ON c.pub_id = p.pub_id;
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

> Revision note 3: reviewed definitions and examples for Day-04.

> Revision note 5: reviewed definitions and examples for Day-04.

> Revision note 7: reviewed definitions and examples for Day-04.
