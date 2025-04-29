-- Day-29: Introduction to NoSQL Databases — Document, Key-Value & CAP Theorem
-- File: db_lab.sql | Engine: SQLite3 | Course: Database Management Systems
-- Run: sqlite3 :memory: < db_lab.sql   (or execute via db_demo.py)

PRAGMA foreign_keys = ON;
DROP TABLE IF EXISTS kv_store;
DROP TABLE IF EXISTS docs;
-- Key-value store: one key, one opaque value
CREATE TABLE kv_store (k TEXT PRIMARY KEY, v TEXT);
INSERT INTO kv_store VALUES ('user:1','Asha'),('user:2','Ben'),('session:9','active');
-- Document store emulation: JSON text per row (requires SQLite JSON1, bundled in modern builds)
CREATE TABLE docs (id INTEGER PRIMARY KEY, body TEXT NOT NULL CHECK (json_valid(body)));
INSERT INTO docs (body) VALUES
 ('{"name":"Asha","skills":["sql","python"],"city":"Pune"}'),
 ('{"name":"Ben","skills":["java"],"city":"Mumbai"}'),
 ('{"name":"Chitra","skills":["sql"],"extra":{"github":"chitra"}}');
-- Schema-less: documents may have different fields

-- Study notes:
--   * NoSQL families: key-value, document, column-family, graph.
--   * Schema flexibility and horizontal scaling versus weaker joins and transactions.
--   * CAP theorem: under a network partition choose consistency (CP) or availability (AP).
--   * BASE: Basically Available, Soft state, Eventually consistent.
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
