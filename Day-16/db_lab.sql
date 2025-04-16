-- Day-16: Partial Dependencies & Second Normal Form (2NF) Decomposition
-- File: db_lab.sql | Engine: SQLite3 | Course: Database Management Systems
-- Run: sqlite3 :memory: < db_lab.sql   (or execute via db_demo.py)

PRAGMA foreign_keys = ON;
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

-- Study notes:
--   * A partial dependency: a non-prime attribute depends on part of a composite candidate key.
--   * 2NF = 1NF + no partial dependencies.
--   * Decompose so each non-key attribute depends on the whole key.
--   * Decomposition should be lossless (natural join restores the original).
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
--  11. Extension task: add one more sample row and re-check every query result.
--  12. Extension task: add one more sample row and re-check every query result.
