-- Day-25: Concurrency Anomalies — Dirty Read, Non-Repeatable Read & Phantom Read
-- File: db_lab.sql | Engine: SQLite3 | Course: Database Management Systems
-- Run: sqlite3 :memory: < db_lab.sql   (or execute via db_demo.py)

PRAGMA foreign_keys = ON;
DROP TABLE IF EXISTS anomaly_demo;
DROP TABLE IF EXISTS isolation_levels;
CREATE TABLE anomaly_demo (id INTEGER PRIMARY KEY, label TEXT, value INTEGER);
INSERT INTO anomaly_demo VALUES (1,'x',100),(2,'y',200);
-- Isolation level / anomaly matrix (1 = possible, 0 = prevented)
CREATE TABLE isolation_levels (level_name TEXT PRIMARY KEY, dirty INTEGER, non_repeatable INTEGER, phantom INTEGER);
INSERT INTO isolation_levels VALUES
 ('READ UNCOMMITTED',1,1,1),
 ('READ COMMITTED',0,1,1),
 ('REPEATABLE READ',0,0,1),
 ('SERIALIZABLE',0,0,0);
-- SQLite is SERIALIZABLE by default for a single writer, so anomalies are shown as timelines.

-- Study notes:
--   * Dirty read: reading uncommitted data that is later rolled back.
--   * Non-repeatable read: the same row read twice gives different values.
--   * Phantom read: the same range query returns new rows the second time.
--   * Isolation levels: READ UNCOMMITTED, READ COMMITTED, REPEATABLE READ, SERIALIZABLE.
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
