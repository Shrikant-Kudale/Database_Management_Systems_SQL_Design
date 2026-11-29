<h1 align="center">🗄️ Database-Management-Systems-SQL-Design</h1>

<p align="center"><strong>A 30-Day Undergraduate Database Management Systems, SQL & Storage Architecture Study Repository</strong></p>

<p align="center">
  <img src="https://img.shields.io/badge/SQL-Relational_Design-4479A1?style=for-the-badge&logo=postgresql&logoColor=white" alt="SQL" />
  <img src="https://img.shields.io/badge/SQLite3-Database_Engine-003B57?style=for-the-badge&logo=sqlite&logoColor=white" alt="SQLite3" />
  <img src="https://img.shields.io/badge/Python-3.14-3776AB?style=for-the-badge&logo=python&logoColor=white" alt="Python" />
  <img src="https://img.shields.io/badge/ACID-Transactions_%26_Indexing-2EA44F?style=for-the-badge&logo=databricks&logoColor=white" alt="Transactions" />
</p>

---

## 🛠️ Key Skills & Competencies Learned

* **Data Modeling & Relational Theory:** Designing Entity-Relationship (ER) and Extended ER diagrams, translating schemas into relational tables, enforcing key constraints, and formulating queries using Relational Algebra ($\sigma, \pi, \bowtie, \div$).
* **Advanced SQL & Application Integration:** Writing complex DDL, DML, and DQL queries featuring multi-table joins, correlated subqueries, aggregate groupings, updatable views, and parameterized Python database connectors (`sqlite3`).
* **Database Normalization & Schema Optimization:** Eliminating data anomalies via Functional Dependencies and Armstrong's Axioms ($X^+$), decomposing relations across 1NF, 2NF, 3NF, and BCNF while preserving lossless joins.
* **Storage Internals, Indexing & Query Tuning:** Analyzing heap/sorted file organizations, calculating B-Tree and B+ Tree fan-out heights, and optimizing query execution plans using `EXPLAIN QUERY PLAN`.
* **Transactions, Concurrency & NoSQL:** Managing ACID transactions, testing conflict serializability via precedence graphs, preventing deadlocks and concurrency anomalies (2PL, Wait-Die/Wound-Wait), implementing Write-Ahead Logging (WAL), and contrasting RDBMS with NoSQL & CAP theorem principles.

---

## 💡 Core Idea & Repository Overview

This repository is a comprehensive 30-day undergraduate Database Management Systems (DBMS) curriculum covering the full spectrum of database engineering—from conceptual ER modeling and formal relational algebra to low-level B+ tree indexing, concurrency control, and crash recovery. Every daily folder integrates theoretical foundations, mathematical notation, ER sketches, executable SQL scripts (`db_lab.sql`), and interactive Python demonstrations (`db_demo.py`).

### DBMS Architecture & Learning Progression

```mermaid
graph LR
    A[Days 1-7: ER Modeling & Relational Algebra] --> B[Days 8-13: SQL DDL, DML, Joins & Views]
    B --> C[Days 14-18: Functional Dependencies & Normalization]
    C --> D[Days 19-22: Python Integration, Indexing & Tuning]
    D --> E[Days 23-30: ACID, Concurrency, WAL, NoSQL & Capstone]
    
    style A fill:#1e293b,stroke:#38bdf8,stroke-width:2px,color:#fff
    style B fill:#1e293b,stroke:#818cf8,stroke-width:2px,color:#fff
    style C fill:#1e293b,stroke:#34d399,stroke-width:2px,color:#fff
    style D fill:#1e293b,stroke:#fbbf24,stroke-width:2px,color:#fff
    style E fill:#1e293b,stroke:#f87171,stroke-width:2px,color:#fff
