-- Day-21: B-Tree & B+ Tree Indexing Internals and Fan-Out Height Calculations
-- File: db_lab.sql | Engine: SQLite3 | Course: Database Management Systems
-- Run: sqlite3 :memory: < db_lab.sql   (or execute via db_demo.py)

PRAGMA foreign_keys = ON;
DROP TABLE IF EXISTS btree_params;
CREATE TABLE btree_params (block_size INTEGER, key_size INTEGER, ptr_size INTEGER, n_keys INTEGER);
INSERT INTO btree_params VALUES (4096, 8, 8, 10000000);
-- Fan-out from p*ptr + (p-1)*key <= block  =>  p = floor((block + key) / (ptr + key))
-- Height (computed in the Python demo) = ceil(log(n_keys) / log(p))

-- Study notes:
--   * B-tree nodes keep keys and data pointers; B+ tree stores data only in linked leaves.
--   * Fan-out p: max child pointers per node; node size limits p.
--   * Height h satisfies roughly p^h >= number of keys, so h = ceil(log_p(N)).
--   * B+ leaf links make range scans efficient.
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
