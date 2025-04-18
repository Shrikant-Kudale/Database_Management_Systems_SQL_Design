-- Day-18: Boyce-Codd Normal Form (BCNF) & Lossless-Join Property
-- File: db_lab.sql | Engine: SQLite3 | Course: Database Management Systems
-- Run: sqlite3 :memory: < db_lab.sql   (or execute via db_demo.py)

PRAGMA foreign_keys = ON;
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

-- Study notes:
--   * BCNF: for every non-trivial FD X -> Y, X must be a super key.
--   * BCNF is stricter than 3NF; it may lose dependency preservation.
--   * Lossless join: R1 natural-join R2 = R, which holds if R1 ∩ R2 is a key of R1 or R2.
--   * Decompose using the violating FD: R(X,Y,rest) -> R1(X,Y) and R2(X,rest).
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
