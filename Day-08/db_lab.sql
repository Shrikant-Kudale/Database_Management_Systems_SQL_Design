-- Day-08: SQL DDL Commands — CREATE, ALTER, DROP & Integrity Constraints
-- File: db_lab.sql | Engine: SQLite3 | Course: Database Management Systems
-- Run: sqlite3 :memory: < db_lab.sql   (or execute via db_demo.py)

PRAGMA foreign_keys = ON;
DROP TABLE IF EXISTS employee_ddl;
DROP TABLE IF EXISTS dept_ddl;
CREATE TABLE dept_ddl (
    dept_id INTEGER PRIMARY KEY,
    name    TEXT NOT NULL UNIQUE
);
CREATE TABLE employee_ddl (
    emp_id  INTEGER PRIMARY KEY,
    name    TEXT NOT NULL,
    salary  REAL DEFAULT 30000 CHECK (salary >= 0),
    dept_id INTEGER,
    FOREIGN KEY (dept_id) REFERENCES dept_ddl(dept_id) ON DELETE SET NULL
);
-- ALTER: add a column, then rename the table
ALTER TABLE employee_ddl ADD COLUMN email TEXT;
INSERT INTO dept_ddl VALUES (1,'Engineering'),(2,'HR');
INSERT INTO employee_ddl (emp_id,name,dept_id,email) VALUES (1,'Isha',1,'isha@x.com'),(2,'Jai',2,'jai@x.com');
INSERT INTO employee_ddl (emp_id,name,salary,dept_id) VALUES (3,'Kiran',45000,1);
ALTER TABLE employee_ddl RENAME TO staff_ddl;

-- Study notes:
--   * CREATE defines tables; ALTER changes them; DROP removes them.
--   * Constraints: PRIMARY KEY, UNIQUE, NOT NULL, CHECK, DEFAULT, FOREIGN KEY.
--   * SQLite supports ALTER TABLE ADD COLUMN / RENAME but limited DROP COLUMN support in old versions.
--   * Enable foreign keys in SQLite with PRAGMA foreign_keys = ON.
-- Exercises:
--   1. Add two more rows and re-run the queries in db_demo.py.
--   2. Write one new query that answers a question about this schema.
--   3. Identify the keys and constraints in this schema and justify each one.
--   4. Sketch the ER diagram from README.md and map it to these tables.
