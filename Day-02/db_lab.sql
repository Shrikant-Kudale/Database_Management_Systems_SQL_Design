-- Day-02: Entity-Relationship (ER) Modeling — Entities, Attributes & Relationships
-- File: db_lab.sql | Engine: SQLite3 | Course: Database Management Systems
-- Run: sqlite3 :memory: < db_lab.sql   (or execute via db_demo.py)

PRAGMA foreign_keys = ON;
DROP TABLE IF EXISTS emp_phone;
DROP TABLE IF EXISTS employee;
DROP TABLE IF EXISTS department;
CREATE TABLE department (dept_id INTEGER PRIMARY KEY, dept_name TEXT NOT NULL UNIQUE);
CREATE TABLE employee (
    emp_id  INTEGER PRIMARY KEY,
    name    TEXT NOT NULL,
    dob     TEXT,                              -- age is DERIVED, so not stored
    dept_id INTEGER REFERENCES department(dept_id)  -- N:1 WORKS_IN
);
-- Multi-valued attribute becomes its own table
CREATE TABLE emp_phone (emp_id INTEGER REFERENCES employee(emp_id), phone TEXT, PRIMARY KEY (emp_id, phone));
INSERT INTO department VALUES (1,'Sales'),(2,'Research');
INSERT INTO employee VALUES (10,'Ravi','1999-05-04',1),(11,'Sana','2001-09-12',2),(12,'Tara','2000-01-30',2);
INSERT INTO emp_phone VALUES (10,'98220-11111'),(10,'98220-22222'),(11,'98230-33333');

-- Study notes:
--   * An entity is a distinguishable real-world object; an entity set is a collection of similar entities.
--   * Attribute kinds: simple, composite, multi-valued, derived (e.g. age from birth date), key.
--   * Relationship sets have a degree (binary, ternary) and cardinality (1:1, 1:N, M:N).
--   * Participation can be total (every entity must take part) or partial.
-- Exercises:
--   1. Add two more rows and re-run the queries in db_demo.py.
--   2. Write one new query that answers a question about this schema.
--   3. Identify the keys and constraints in this schema and justify each one.
--   4. Sketch the ER diagram from README.md and map it to these tables.
--   5. List one anomaly or error this design prevents.
--   6. Rewrite one query using a different SQL construct.
--   7. Explain how this topic would change with a million rows.
--   8. Compare your solution with a classmate's and note differences.
