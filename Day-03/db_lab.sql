-- Day-03: Extended ER Features — Weak Entities, Generalization & Specialization
-- File: db_lab.sql | Engine: SQLite3 | Course: Database Management Systems
-- Run: sqlite3 :memory: < db_lab.sql   (or execute via db_demo.py)

PRAGMA foreign_keys = ON;
DROP TABLE IF EXISTS dependent;
DROP TABLE IF EXISTS student_sub;
DROP TABLE IF EXISTS employee_sub;
DROP TABLE IF EXISTS person;
CREATE TABLE person (pid INTEGER PRIMARY KEY, name TEXT NOT NULL, kind TEXT CHECK (kind IN ('E','S')));
-- Subclass tables share the superclass key (specialization)
CREATE TABLE employee_sub (pid INTEGER PRIMARY KEY REFERENCES person(pid), salary REAL);
CREATE TABLE student_sub  (pid INTEGER PRIMARY KEY REFERENCES person(pid), cgpa REAL);
-- Weak entity: PK = owner key + partial key
CREATE TABLE dependent (
    pid      INTEGER REFERENCES employee_sub(pid) ON DELETE CASCADE,
    dep_name TEXT,
    relation TEXT,
    PRIMARY KEY (pid, dep_name)
);
INSERT INTO person VALUES (1,'Mira','E'),(2,'Nikhil','S'),(3,'Omar','E');
INSERT INTO employee_sub VALUES (1,55000),(3,62000);
INSERT INTO student_sub VALUES (2,8.4);
INSERT INTO dependent VALUES (1,'Kabir','son'),(1,'Lata','spouse'),(3,'Kabir','son');

-- Study notes:
--   * A weak entity has no key of its own; it is identified by its owner plus a partial key (discriminator).
--   * Specialization splits an entity set into subclasses; generalization merges subclasses into a superclass.
--   * Constraints: disjoint vs overlapping, total vs partial.
--   * Relational mapping: weak entity PK = owner PK + partial key; subclasses reference the superclass key.
-- Exercises:
--   1. Add two more rows and re-run the queries in db_demo.py.
--   2. Write one new query that answers a question about this schema.
--   3. Identify the keys and constraints in this schema and justify each one.
--   4. Sketch the ER diagram from README.md and map it to these tables.
