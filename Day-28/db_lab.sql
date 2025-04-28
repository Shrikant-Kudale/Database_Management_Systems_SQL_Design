-- Day-28: Database Recovery — Write-Ahead Logging (WAL), Checkpoints & Shadow Paging
-- File: db_lab.sql | Engine: SQLite3 | Course: Database Management Systems
-- Run: sqlite3 :memory: < db_lab.sql   (or execute via db_demo.py)

PRAGMA foreign_keys = ON;
DROP TABLE IF EXISTS wal_log;
DROP TABLE IF EXISTS data_page;
CREATE TABLE data_page (item TEXT PRIMARY KEY, value INTEGER);
INSERT INTO data_page VALUES ('A',100),('B',5);
CREATE TABLE wal_log (lsn INTEGER PRIMARY KEY, txn TEXT, kind TEXT, item TEXT, old_val INTEGER, new_val INTEGER);
INSERT INTO wal_log VALUES
 (1,'T1','START',NULL,NULL,NULL),
 (2,'T1','UPDATE','A',100,150),
 (3,'T1','COMMIT',NULL,NULL,NULL),
 (4,'T2','START',NULL,NULL,NULL),
 (5,'T2','UPDATE','B',5,9);
-- Crash after LSN 5: T1 committed (REDO), T2 not (UNDO)

-- Study notes:
--   * Failures: transaction, system crash, media failure.
--   * WAL rule: log records reach stable storage before the data page they describe.
--   * Recovery: REDO committed work, UNDO uncommitted work; checkpoints limit how far back to scan.
--   * Shadow paging keeps old and new page tables and switches on commit (no log needed).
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
