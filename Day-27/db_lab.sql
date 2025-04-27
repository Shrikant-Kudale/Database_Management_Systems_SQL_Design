-- Day-27: Deadlock Handling in Databases — Wait-For Graphs, Wait-Die & Wound-Wait
-- File: db_lab.sql | Engine: SQLite3 | Course: Database Management Systems
-- Run: sqlite3 :memory: < db_lab.sql   (or execute via db_demo.py)

PRAGMA foreign_keys = ON;
DROP TABLE IF EXISTS wait_for;
DROP TABLE IF EXISTS txn_ts;
CREATE TABLE txn_ts (txn TEXT PRIMARY KEY, ts INTEGER);
INSERT INTO txn_ts VALUES ('T1',10),('T2',20),('T3',30);
CREATE TABLE wait_for (waiter TEXT, holder TEXT);
INSERT INTO wait_for VALUES ('T1','T2'),('T2','T3'),('T3','T1');
-- Wait-Die: older requester waits; younger requester dies
-- Wound-Wait: older requester wounds holder; younger requester waits

-- Study notes:
--   * Deadlock: transactions wait for each other in a cycle.
--   * Detection: build a wait-for graph; a cycle means deadlock; abort a victim.
--   * Wait-Die (non-preemptive): older waits for younger; younger requesting from older dies.
--   * Wound-Wait (preemptive): older wounds (aborts) younger; younger waits for older.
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
