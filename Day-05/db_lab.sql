-- Day-05: Keys in RDBMS — Super, Candidate, Primary, Alternate & Foreign Keys
-- File: db_lab.sql | Engine: SQLite3 | Course: Database Management Systems
-- Run: sqlite3 :memory: < db_lab.sql   (or execute via db_demo.py)

PRAGMA foreign_keys = ON;
DROP TABLE IF EXISTS visa;
DROP TABLE IF EXISTS person_keys;
CREATE TABLE person_keys (
    person_id   INTEGER PRIMARY KEY,   -- primary key
    passport_no TEXT NOT NULL UNIQUE,  -- alternate (candidate) key
    email       TEXT NOT NULL UNIQUE,  -- alternate (candidate) key
    name        TEXT NOT NULL
);
CREATE TABLE visa (
    visa_id   INTEGER PRIMARY KEY,
    person_id INTEGER NOT NULL REFERENCES person_keys(person_id) ON DELETE RESTRICT,
    country   TEXT
);
INSERT INTO person_keys VALUES (1,'P1001','a@x.com','Asha'),(2,'P1002','b@x.com','Ben'),(3,'P1003','c@x.com','Chitra');
INSERT INTO visa VALUES (1,1,'Japan'),(2,1,'France'),(3,3,'Canada');
-- Uniqueness check: is {name} a candidate key? (it is unique only by luck of this data)
-- SELECT COUNT(*) = COUNT(DISTINCT name) FROM person_keys;

-- Study notes:
--   * Super key: any attribute set that uniquely identifies tuples.
--   * Candidate key: a minimal super key.  Primary key: the chosen candidate key (no NULLs).
--   * Alternate keys: remaining candidate keys, enforced with UNIQUE.
--   * Foreign key: attributes referencing a candidate key of another relation (referential integrity).
-- Exercises:
--   1. Add two more rows and re-run the queries in db_demo.py.
--   2. Write one new query that answers a question about this schema.
--   3. Identify the keys and constraints in this schema and justify each one.
--   4. Sketch the ER diagram from README.md and map it to these tables.
--   5. List one anomaly or error this design prevents.
--   6. Rewrite one query using a different SQL construct.
