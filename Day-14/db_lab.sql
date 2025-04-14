-- Day-14: Functional Dependencies & Armstrong's Axioms (Attribute Closure $X^+$)
-- File: db_lab.sql | Engine: SQLite3 | Course: Database Management Systems
-- Run: sqlite3 :memory: < db_lab.sql   (or execute via db_demo.py)

PRAGMA foreign_keys = ON;
DROP TABLE IF EXISTS r_rel;
CREATE TABLE r_rel (a INTEGER, b INTEGER, c INTEGER, d INTEGER);
INSERT INTO r_rel VALUES (1,10,100,1000),(2,10,100,1000),(3,20,200,2000),(4,20,200,2000);
-- Empirically test a dependency X -> Y: no X group may have two distinct Y values.
-- A -> B holds when this returns zero rows:
--   SELECT a FROM r_rel GROUP BY a HAVING COUNT(DISTINCT b) > 1;
DROP TABLE IF EXISTS fd;
CREATE TABLE fd (lhs TEXT, rhs TEXT);
INSERT INTO fd VALUES ('A','B'),('B','C'),('C','D');

-- Study notes:
--   * X -> Y holds if equal X values always imply equal Y values.
--   * Armstrong's axioms: reflexivity, augmentation, transitivity (sound and complete).
--   * Derived rules: union, decomposition, pseudo-transitivity.
--   * Closure X+ is the set of attributes determined by X; X is a super key if X+ = R.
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
--  13. Extension task: add one more sample row and re-check every query result.
--  14. Extension task: add one more sample row and re-check every query result.
