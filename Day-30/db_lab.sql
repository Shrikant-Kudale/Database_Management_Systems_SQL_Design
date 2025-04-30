-- Day-30: Capstone — University Course Registration Normalized DB & Python CLI
-- File: db_lab.sql | Engine: SQLite3 | Course: Database Management Systems
-- Run: sqlite3 :memory: < db_lab.sql   (or execute via db_demo.py)

PRAGMA foreign_keys = ON;
DROP VIEW IF EXISTS v_course_load;
DROP TABLE IF EXISTS enrolment;
DROP TABLE IF EXISTS course_cap;
DROP TABLE IF EXISTS student_cap;
DROP TABLE IF EXISTS dept_cap;
CREATE TABLE dept_cap (dept_id INTEGER PRIMARY KEY, dept_name TEXT NOT NULL UNIQUE);
CREATE TABLE student_cap (sid INTEGER PRIMARY KEY, name TEXT NOT NULL, dept_id INTEGER REFERENCES dept_cap(dept_id));
CREATE TABLE course_cap (
    cid TEXT PRIMARY KEY, title TEXT NOT NULL,
    credits INTEGER CHECK (credits BETWEEN 1 AND 6),
    capacity INTEGER NOT NULL CHECK (capacity > 0),
    dept_id INTEGER REFERENCES dept_cap(dept_id)
);
CREATE TABLE enrolment (
    sid INTEGER REFERENCES student_cap(sid), cid TEXT REFERENCES course_cap(cid),
    semester TEXT, grade TEXT, PRIMARY KEY (sid, cid, semester)
);
CREATE INDEX idx_enrol_cid ON enrolment(cid);
INSERT INTO dept_cap VALUES (1,'Computer Science'),(2,'Electrical');
INSERT INTO student_cap VALUES (1,'Asha',1),(2,'Ben',1),(3,'Chitra',2);
INSERT INTO course_cap VALUES ('CS101','Databases',4,2,1),('EE101','Circuits',3,30,2);
INSERT INTO enrolment VALUES (1,'CS101','2025S','A'),(2,'CS101','2025S',NULL);
CREATE VIEW v_course_load AS
SELECT c.cid, c.title, c.capacity, COUNT(e.sid) AS enrolled
FROM course_cap c LEFT JOIN enrolment e ON e.cid = c.cid GROUP BY c.cid;

-- Study notes:
--   * Design: students, courses, instructors, departments, enrolments in 3NF/BCNF.
--   * Constraints: PK/FK, CHECK on credits, UNIQUE course codes, capacity checks.
--   * Python CLI uses parameterized queries and transactions.
--   * Reporting uses joins, aggregates, views and indexes learned throughout the month.
-- Exercises:
--   1. Add two more rows and re-run the queries in db_demo.py.
--   2. Write one new query that answers a question about this schema.
