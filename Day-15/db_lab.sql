-- Day-15: Update, Insertion & Deletion Anomalies and First Normal Form (1NF)
-- File: db_lab.sql | Engine: SQLite3 | Course: Database Management Systems
-- Run: sqlite3 :memory: < db_lab.sql   (or execute via db_demo.py)

PRAGMA foreign_keys = ON;
DROP TABLE IF EXISTS stud_unf;
DROP TABLE IF EXISTS stud_phone;
DROP TABLE IF EXISTS stud_1nf;
-- Violates 1NF: comma-separated multi-valued attribute
CREATE TABLE stud_unf (sid INTEGER, name TEXT, phones TEXT);
INSERT INTO stud_unf VALUES (1,'Asha','98220,98221'),(2,'Ben','98230');
-- Anomaly demo: repeating dept info in a denormalized table
DROP TABLE IF EXISTS stud_dept_flat;
CREATE TABLE stud_dept_flat (sid INTEGER, name TEXT, dept TEXT, dept_head TEXT);
INSERT INTO stud_dept_flat VALUES (1,'Asha','CS','Dr. Rao'),(2,'Ben','CS','Dr. Rao'),(3,'Chitra','EE','Dr. Sen');
-- Update anomaly: changing the CS head in only one row creates inconsistency
-- Insertion anomaly: cannot add a department with no students
-- Deletion anomaly: deleting Chitra loses the fact that Dr. Sen heads EE
-- 1NF repair
CREATE TABLE stud_1nf (sid INTEGER PRIMARY KEY, name TEXT);
CREATE TABLE stud_phone (sid INTEGER REFERENCES stud_1nf(sid), phone TEXT, PRIMARY KEY (sid, phone));
INSERT INTO stud_1nf VALUES (1,'Asha'),(2,'Ben');
INSERT INTO stud_phone VALUES (1,'98220'),(1,'98221'),(2,'98230');

-- Study notes:
--   * Redundancy causes update, insertion and deletion anomalies.
--   * 1NF: every attribute holds atomic values; no repeating groups or multi-valued cells.
--   * Fix: split multi-valued data into rows or a separate table.
--   * Anomalies motivate the higher normal forms.
-- Exercises:
--   1. Add two more rows and re-run the queries in db_demo.py.
--   2. Write one new query that answers a question about this schema.
--   3. Identify the keys and constraints in this schema and justify each one.
--   4. Sketch the ER diagram from README.md and map it to these tables.
--   5. List one anomaly or error this design prevents.
