-- Day-01: File Systems vs. DBMS, Three-Schema Architecture & Data Independence
-- File: db_lab.sql | Engine: SQLite3 | Course: Database Management Systems
-- Run: sqlite3 :memory: < db_lab.sql   (or execute via db_demo.py)

PRAGMA foreign_keys = ON;
DROP TABLE IF EXISTS flat_orders;
DROP VIEW IF EXISTS v_order_summary;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customer;
-- File-system style: customer data repeated in every record (redundancy)
CREATE TABLE flat_orders (order_id INTEGER, cust_name TEXT, cust_city TEXT, item TEXT, qty INTEGER);
INSERT INTO flat_orders VALUES (1,'Asha','Pune','Pen',10),(2,'Asha','Pune','Book',2),(3,'Ben','Mumbai','Pen',5);
-- DBMS style: customer stored once, referenced by key
CREATE TABLE customer (cust_id INTEGER PRIMARY KEY, name TEXT NOT NULL, city TEXT);
CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    cust_id  INTEGER NOT NULL REFERENCES customer(cust_id),
    item     TEXT, qty INTEGER CHECK (qty > 0)
);
INSERT INTO customer VALUES (1,'Asha','Pune'),(2,'Ben','Mumbai');
INSERT INTO orders VALUES (1,1,'Pen',10),(2,1,'Book',2),(3,2,'Pen',5);
-- External schema: a view hides the physical join (logical data independence)
CREATE VIEW v_order_summary AS
SELECT o.order_id, c.name, c.city, o.item, o.qty
FROM orders o JOIN customer c ON c.cust_id = o.cust_id;

-- Study notes:
--   * A file system stores raw files; each application defines its own format, causing redundancy and inconsistency.
--   * A DBMS adds a catalog, query language, constraints, concurrency control and recovery on top of stored data.
--   * Three-schema architecture: external (views) -> conceptual (logical schema) -> internal (physical storage).
--   * Logical data independence: change the conceptual schema without breaking external views.
--   * Physical data independence: change storage/indexes without changing the conceptual schema.
-- Exercises:
--   1. Add two more rows and re-run the queries in db_demo.py.
--   2. Write one new query that answers a question about this schema.
