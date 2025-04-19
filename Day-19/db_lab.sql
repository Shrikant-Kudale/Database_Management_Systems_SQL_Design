-- Day-19: Connecting Python to Relational Databases (sqlite3 & Parameterized Queries)
-- File: db_lab.sql | Engine: SQLite3 | Course: Database Management Systems
-- Run: sqlite3 :memory: < db_lab.sql   (or execute via db_demo.py)

PRAGMA foreign_keys = ON;
DROP TABLE IF EXISTS users;
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY AUTOINCREMENT,
    username TEXT NOT NULL UNIQUE,
    email TEXT,
    age INTEGER CHECK (age >= 0)
);
INSERT INTO users (username,email,age) VALUES ('asha','asha@x.com',21),('ben','ben@x.com',22);
-- Unsafe (never do this):   "SELECT * FROM users WHERE username = '" + name + "'"
-- Safe: use placeholders:   conn.execute("SELECT * FROM users WHERE username = ?", (name,))

-- Study notes:
--   * sqlite3.connect() returns a connection; cursor.execute() runs SQL.
--   * Parameterized queries (? placeholders) prevent SQL injection - never format user input into SQL strings.
--   * commit() persists changes; rollback() undoes them; connections are context managers for transactions.
--   * row_factory = sqlite3.Row gives dict-like rows.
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
