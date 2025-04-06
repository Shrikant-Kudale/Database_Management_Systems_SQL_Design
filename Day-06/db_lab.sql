-- Day-06: Relational Algebra — Selection ($\sigma$), Projection ($\pi$) & Set Operations
-- File: db_lab.sql | Engine: SQLite3 | Course: Database Management Systems
-- Run: sqlite3 :memory: < db_lab.sql   (or execute via db_demo.py)

PRAGMA foreign_keys = ON;
DROP TABLE IF EXISTS enrol;
DROP TABLE IF EXISTS course;
DROP TABLE IF EXISTS student;
CREATE TABLE student (
    sid  INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    dept TEXT,
    gpa  REAL CHECK (gpa BETWEEN 0 AND 10)
);
CREATE TABLE course (
    cid     TEXT PRIMARY KEY,
    title   TEXT NOT NULL,
    credits INTEGER DEFAULT 3
);
CREATE TABLE enrol (
    sid   INTEGER REFERENCES student(sid),
    cid   TEXT REFERENCES course(cid),
    grade TEXT,
    PRIMARY KEY (sid, cid)
);
INSERT INTO student VALUES (1,'Asha','CS',8.9),(2,'Ben','CS',7.4),(3,'Chitra','EE',9.1),(4,'Dev','ME',6.8),(5,'Esha','CS',8.2);
INSERT INTO course VALUES ('DB101','Databases',4),('OS101','Operating Systems',4),('MA101','Calculus',3),('PH101','Physics',3);
INSERT INTO enrol VALUES (1,'DB101','A'),(1,'OS101','B'),(2,'DB101','B'),(3,'MA101','A'),(3,'DB101','A'),(5,'OS101','C');
-- Set operations on two union-compatible projections
CREATE VIEW cs_students AS SELECT sid FROM student WHERE dept = 'CS';
CREATE VIEW db_students AS SELECT sid FROM enrol WHERE cid = 'DB101';

-- Study notes:
--   * Selection sigma filters rows by a predicate; projection pi keeps chosen columns and removes duplicates.
--   * Union, intersection and difference need union-compatible relations (same arity and domains).
--   * Cartesian product multiplies cardinalities: |R x S| = |R| * |S|.
--   * SQL SELECT DISTINCT corresponds to pi; WHERE corresponds to sigma.
-- Exercises:
--   1. Add two more rows and re-run the queries in db_demo.py.
--   2. Write one new query that answers a question about this schema.
