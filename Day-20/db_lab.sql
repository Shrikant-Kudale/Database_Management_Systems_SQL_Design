-- Day-20: File Organization, Heap/Sorted Files & Primary/Secondary Indexing
-- File: db_lab.sql | Engine: SQLite3 | Course: Database Management Systems
-- Run: sqlite3 :memory: < db_lab.sql   (or execute via db_demo.py)

PRAGMA foreign_keys = ON;
DROP TABLE IF EXISTS records;
DROP TABLE IF EXISTS file_params;
CREATE TABLE records (rec_id INTEGER PRIMARY KEY, name TEXT, city TEXT);
INSERT INTO records VALUES (1,'Asha','Pune'),(2,'Ben','Mumbai'),(3,'Chitra','Pune'),(4,'Dev','Delhi'),(5,'Esha','Pune');
-- Secondary index on a non-key column
CREATE INDEX idx_records_city ON records(city);
-- Block-access cost model parameters
CREATE TABLE file_params (r INTEGER, record_size INTEGER, block_size INTEGER);
INSERT INTO file_params VALUES (30000, 100, 1024);

-- Study notes:
--   * Heap file: records appended anywhere; fast insert, slow search (O(n) page scans).
--   * Sorted file: ordered by a key; binary search costs about log2(B) block accesses.
--   * Primary index: on the ordering key (sparse); secondary index: on a non-ordering field (dense).
--   * Blocking factor bf = floor(block size / record size); blocks B = ceil(r / bf).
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
