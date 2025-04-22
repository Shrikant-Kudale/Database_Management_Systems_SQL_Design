-- Day-22: Query Execution Plans & Basic SQL Optimization (EXPLAIN QUERY PLAN)
-- File: db_lab.sql | Engine: SQLite3 | Course: Database Management Systems
-- Run: sqlite3 :memory: < db_lab.sql   (or execute via db_demo.py)

PRAGMA foreign_keys = ON;
DROP TABLE IF EXISTS big_orders;
CREATE TABLE big_orders (order_id INTEGER PRIMARY KEY, customer TEXT, amount REAL, order_date TEXT);
INSERT INTO big_orders VALUES (1,'Asha',250,'2025-04-01'),(2,'Ben',90,'2025-04-02'),(3,'Asha',410,'2025-04-03'),(4,'Chitra',75,'2025-04-03'),(5,'Dev',320,'2025-04-04');
-- No index yet: expect a SCAN
-- CREATE INDEX idx_big_customer ON big_orders(customer);   (run in Python after plan 1)

-- Study notes:
--   * The optimizer chooses between table scans and index searches using cost estimates.
--   * EXPLAIN QUERY PLAN shows SCAN (full table) vs SEARCH ... USING INDEX.
--   * Push selections early, avoid SELECT *, index join and filter columns.
--   * Functions on indexed columns (e.g. lower(col)) can prevent index use.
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
