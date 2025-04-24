-- Day-24: Transaction Schedules, Serializability & Precedence Graphs
-- File: db_lab.sql | Engine: SQLite3 | Course: Database Management Systems
-- Run: sqlite3 :memory: < db_lab.sql   (or execute via db_demo.py)

PRAGMA foreign_keys = ON;
DROP TABLE IF EXISTS schedule;
CREATE TABLE schedule (step INTEGER PRIMARY KEY, txn TEXT, op TEXT CHECK (op IN ('R','W')), item TEXT);
INSERT INTO schedule VALUES (1,'T1','R','X'),(2,'T2','R','X'),(3,'T1','W','X'),(4,'T2','W','X'),(5,'T1','R','Y'),(6,'T2','W','Y');
-- Conflicting pairs: same item, different txns, at least one write, ordered by step

-- Study notes:
--   * A schedule interleaves operations of several transactions.
--   * Conflicting operations: same item, different transactions, at least one write.
--   * Conflict serializable iff the precedence graph is acyclic.
--   * Equivalent serial order = topological order of the graph.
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
--  17. Extension task: add one more sample row and re-check every query result.
--  18. Extension task: add one more sample row and re-check every query result.
--  19. Extension task: add one more sample row and re-check every query result.
