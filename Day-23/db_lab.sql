-- Day-23: Transaction Management & ACID Properties (Atomicity, Consistency, Isolation, Durability)
-- File: db_lab.sql | Engine: SQLite3 | Course: Database Management Systems
-- Run: sqlite3 :memory: < db_lab.sql   (or execute via db_demo.py)

PRAGMA foreign_keys = ON;
DROP TABLE IF EXISTS account;
CREATE TABLE account (acc_id INTEGER PRIMARY KEY, owner TEXT, balance REAL CHECK (balance >= 0));
INSERT INTO account VALUES (1,'Asha',1000),(2,'Ben',500);
-- Atomic transfer of 200 from Asha to Ben (run as one transaction):
-- BEGIN;
--   UPDATE account SET balance = balance - 200 WHERE acc_id = 1;
--   UPDATE account SET balance = balance + 200 WHERE acc_id = 2;
-- COMMIT;
-- The CHECK constraint (consistency) makes an overdraft fail and the transaction roll back.

-- Study notes:
--   * A transaction is a logical unit of work: BEGIN ... COMMIT or ROLLBACK.
--   * Atomicity: all or nothing.  Consistency: constraints hold before and after.
--   * Isolation: concurrent transactions behave as if serial.  Durability: committed data survives crashes.
--   * Transaction states: active, partially committed, committed, failed, aborted.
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
