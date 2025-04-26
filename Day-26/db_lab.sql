-- Day-26: Lock-Based Concurrency Control — Shared/Exclusive Locks & Two-Phase Locking (2PL)
-- File: db_lab.sql | Engine: SQLite3 | Course: Database Management Systems
-- Run: sqlite3 :memory: < db_lab.sql   (or execute via db_demo.py)

PRAGMA foreign_keys = ON;
DROP TABLE IF EXISTS lock_compat;
DROP TABLE IF EXISTS lock_table;
CREATE TABLE lock_compat (held TEXT, requested TEXT, compatible INTEGER, PRIMARY KEY (held, requested));
INSERT INTO lock_compat VALUES ('S','S',1),('S','X',0),('X','S',0),('X','X',0);
CREATE TABLE lock_table (item TEXT, txn TEXT, mode TEXT CHECK (mode IN ('S','X')), PRIMARY KEY (item, txn));
INSERT INTO lock_table VALUES ('A','T1','S'),('A','T2','S'),('B','T1','X');
-- Can T3 get an X lock on A?  Check every held lock for compatibility.

-- Study notes:
--   * Shared (S) lock for reading, exclusive (X) lock for writing.
--   * Compatibility: S-S allowed; S-X and X-X conflict.
--   * 2PL: growing phase (acquire locks only) then shrinking phase (release only) guarantees conflict serializability.
--   * Strict 2PL holds X locks until commit, avoiding cascading aborts.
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
--  15. Extension task: add one more sample row and re-check every query result.
--  16. Extension task: add one more sample row and re-check every query result.
