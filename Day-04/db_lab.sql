-- Day-04: Converting ER Diagrams into Relational Database Schemas
-- File: db_lab.sql | Engine: SQLite3 | Course: Database Management Systems
-- Run: sqlite3 :memory: < db_lab.sql   (or execute via db_demo.py)

PRAGMA foreign_keys = ON;
DROP TABLE IF EXISTS writes;
DROP TABLE IF EXISTS book;
DROP TABLE IF EXISTS author;
DROP TABLE IF EXISTS contact;
DROP TABLE IF EXISTS publisher;
CREATE TABLE publisher (pub_id INTEGER PRIMARY KEY, pub_name TEXT NOT NULL);
-- 1:1 mapping: FK + UNIQUE
CREATE TABLE contact (contact_id INTEGER PRIMARY KEY, pub_id INTEGER UNIQUE REFERENCES publisher(pub_id), email TEXT);
-- 1:N mapping: FK on the N side (book)
CREATE TABLE book (isbn TEXT PRIMARY KEY, title TEXT NOT NULL, pub_id INTEGER REFERENCES publisher(pub_id));
CREATE TABLE author (author_id INTEGER PRIMARY KEY, name TEXT NOT NULL);
-- M:N mapping: junction table with composite key
CREATE TABLE writes (author_id INTEGER REFERENCES author(author_id), isbn TEXT REFERENCES book(isbn), PRIMARY KEY (author_id, isbn));
INSERT INTO publisher VALUES (1,'Orbit Press'),(2,'Delta Books');
INSERT INTO contact VALUES (1,1,'info@orbit.example'),(2,2,'hello@delta.example');
INSERT INTO book VALUES ('B1','Intro to SQL',1),('B2','Data Models',1),('B3','Indexing',2);
INSERT INTO author VALUES (1,'Rao'),(2,'Iyer');
INSERT INTO writes VALUES (1,'B1'),(2,'B1'),(2,'B2'),(1,'B3');

-- Study notes:
--   * Strong entity -> table; simple attributes -> columns; key attribute -> primary key.
--   * 1:N relationship -> foreign key on the N side.
--   * M:N relationship -> separate junction table with a composite key.
--   * 1:1 relationship -> foreign key on either side (prefer the total-participation side) with UNIQUE.
-- Exercises:
--   1. Add two more rows and re-run the queries in db_demo.py.
--   2. Write one new query that answers a question about this schema.
--   3. Identify the keys and constraints in this schema and justify each one.
--   4. Sketch the ER diagram from README.md and map it to these tables.
--   5. List one anomaly or error this design prevents.
