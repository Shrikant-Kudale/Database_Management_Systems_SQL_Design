-- Day-17: Transitive Dependencies & Third Normal Form (3NF) Decomposition
-- File: db_lab.sql | Engine: SQLite3 | Course: Database Management Systems
-- Run: sqlite3 :memory: < db_lab.sql   (or execute via db_demo.py)

PRAGMA foreign_keys = ON;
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

-- Study notes:
--   * Transitive dependency: key -> A and A -> B with A not a key, so key -> B indirectly.
--   * 3NF: for every FD X -> A, X is a super key or A is a prime attribute.
--   * Decompose by moving the A -> B dependency into its own relation.
--   * 3NF decomposition can always be lossless and dependency preserving.
-- Exercises:
--   1. Add two more rows and re-run the queries in db_demo.py.
--   2. Write one new query that answers a question about this schema.
--   3. Identify the keys and constraints in this schema and justify each one.
--   4. Sketch the ER diagram from README.md and map it to these tables.
--   5. List one anomaly or error this design prevents.
--   6. Rewrite one query using a different SQL construct.
--   7. Explain how this topic would change with a million rows.
--   8. Compare your solution with a classmate's and note differences.
--   9. Summarise today's topic in three sentences.
--  10. Add a CHECK or UNIQUE constraint and test a violating insert.
