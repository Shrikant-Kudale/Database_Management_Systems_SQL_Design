# Database-Management-Systems-SQL-Design

A 30-day undergraduate course repository on Database Management Systems (April 1-30, 2025): ER modeling,
relational algebra, SQL, normalization, indexing, transactions, recovery and NoSQL, with SQLite3 + Python demos.

Each `Day-XX/` folder contains `README.md` (theory, notation, ER sketch, code), `db_lab.sql`, `db_demo.py` and `metadata.json`.

## Curriculum
| Day | Date | Topic |
|-----|------|-------|
| [Day-01](Day-01/) | 2025-04-01 | File Systems vs. DBMS, Three-Schema Architecture & Data Independence |
| [Day-02](Day-02/) | 2025-04-02 | Entity-Relationship (ER) Modeling — Entities, Attributes & Relationships |
| [Day-03](Day-03/) | 2025-04-03 | Extended ER Features — Weak Entities, Generalization & Specialization |
| [Day-04](Day-04/) | 2025-04-04 | Converting ER Diagrams into Relational Database Schemas |
| [Day-05](Day-05/) | 2025-04-05 | Keys in RDBMS — Super, Candidate, Primary, Alternate & Foreign Keys |
| [Day-06](Day-06/) | 2025-04-06 | Relational Algebra — Selection ($\sigma$), Projection ($\pi$) & Set Operations |
| [Day-07](Day-07/) | 2025-04-07 | Relational Algebra — Joins ($\bowtie$), Division ($\div$) & Rename ($\rho$) |
| [Day-08](Day-08/) | 2025-04-08 | SQL DDL Commands — CREATE, ALTER, DROP & Integrity Constraints |
| [Day-09](Day-09/) | 2025-04-09 | SQL DML & DQL Basics — INSERT, UPDATE, DELETE, SELECT & WHERE |
| [Day-10](Day-10/) | 2025-04-10 | SQL Aggregate Functions, GROUP BY & HAVING Clauses |
| [Day-11](Day-11/) | 2025-04-11 | SQL Joins — INNER, LEFT, RIGHT, FULL OUTER & SELF JOIN |
| [Day-12](Day-12/) | 2025-04-12 | Subqueries — Single-Row, Multi-Row (IN, EXISTS, ANY, ALL) & Correlated |
| [Day-13](Day-13/) | 2025-04-13 | SQL Views, Virtual Tables & Updatable View Rules |
| [Day-14](Day-14/) | 2025-04-14 | Functional Dependencies & Armstrong's Axioms (Attribute Closure $X^+$) |
| [Day-15](Day-15/) | 2025-04-15 | Update, Insertion & Deletion Anomalies and First Normal Form (1NF) |
| [Day-16](Day-16/) | 2025-04-16 | Partial Dependencies & Second Normal Form (2NF) Decomposition |
| [Day-17](Day-17/) | 2025-04-17 | Transitive Dependencies & Third Normal Form (3NF) Decomposition |
| [Day-18](Day-18/) | 2025-04-18 | Boyce-Codd Normal Form (BCNF) & Lossless-Join Property |
| [Day-19](Day-19/) | 2025-04-19 | Connecting Python to Relational Databases (sqlite3 & Parameterized Queries) |
| [Day-20](Day-20/) | 2025-04-20 | File Organization, Heap/Sorted Files & Primary/Secondary Indexing |
| [Day-21](Day-21/) | 2025-04-21 | B-Tree & B+ Tree Indexing Internals and Fan-Out Height Calculations |
| [Day-22](Day-22/) | 2025-04-22 | Query Execution Plans & Basic SQL Optimization (EXPLAIN QUERY PLAN) |
| [Day-23](Day-23/) | 2025-04-23 | Transaction Management & ACID Properties (Atomicity, Consistency, Isolation, Durability) |
| [Day-24](Day-24/) | 2025-04-24 | Transaction Schedules, Serializability & Precedence Graphs |
| [Day-25](Day-25/) | 2025-04-25 | Concurrency Anomalies — Dirty Read, Non-Repeatable Read & Phantom Read |
| [Day-26](Day-26/) | 2025-04-26 | Lock-Based Concurrency Control — Shared/Exclusive Locks & Two-Phase Locking (2PL) |
| [Day-27](Day-27/) | 2025-04-27 | Deadlock Handling in Databases — Wait-For Graphs, Wait-Die & Wound-Wait |
| [Day-28](Day-28/) | 2025-04-28 | Database Recovery — Write-Ahead Logging (WAL), Checkpoints & Shadow Paging |
| [Day-29](Day-29/) | 2025-04-29 | Introduction to NoSQL Databases — Document, Key-Value & CAP Theorem |
| [Day-30](Day-30/) | 2025-04-30 | Capstone — University Course Registration Normalized DB & Python CLI |

## Using the backdated commit pipeline
```bash
cd Database-Management-Systems-SQL-Design
python backdate_commit_pipeline.py
```
It asks for an empty GitHub repo URL and min/max commits per day, creates commits dated 2025-04-01 to 2025-04-30
(+05:30), then asks before pushing to `origin main`.

## Running a day's demo
```bash
cd Day-01
python db_demo.py
```
