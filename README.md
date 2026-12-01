# Blood Bank Management System

A multi-branch Blood Bank Management System designed once and implemented using two different database models: **Oracle SQL / PL/SQL (Relational Database)** and **Neo4j / Cypher (Graph Database)**.

Developed as a team project for **BACSE202 – Database Systems** at **VIT Chennai**.

---

## 1. Project Overview

The system models a network of blood bank branches that manage donors, donations, blood inventory, hospitals, and blood requests. It provides end-to-end traceability of blood units, from donor registration and collection to hospital issuance.

### What It Models

- **Donors:** Registered once across the network and allowed to donate at any branch or donation camp.
- **Eligibility Screening:** Mandatory screening before every donation, including haemoglobin, blood pressure, weight, and temperature checks.
- **Donations:** Donations made directly at a branch or through an organised donation camp.
- **Blood Units:** Individually tracked using blood group, component type, collection date, expiry date, and status.
- **Hospitals:** Hospitals can raise blood requests for required blood units.
- **Issuance:** Specific blood units are issued against hospital requests, maintaining complete traceability from donor to hospital.

### Blood Unit Status

| Status | Description |
|---|---|
| Available | Ready for allocation |
| Reserved | Temporarily allocated |
| Issued | Dispatched to a hospital |
| Expired | Past its expiry date |
| Discarded | Removed from usable inventory |

---

## 2. Database Design

The system consists of **9 entities**:

1. Branch
2. Donor
3. DonationCamp
4. EligibilityScreening
5. Donation
6. BloodUnit
7. Hospital
8. BloodRequest
9. Issuance

### Design Approach

- Designed an Entity-Relationship (ER) diagram using **Chen notation** in draw.io.
- Performed functional dependency analysis.
- Normalised the relational schema up to **Boyce-Codd Normal Form (BCNF)**.
- Implemented the same database design independently in Oracle and Neo4j.
- Developed **12 representative queries** in both SQL and Cypher for side-by-side comparison.

### ER Diagram

![Blood Bank Management System ER Diagram](docs/er-diagram.png)

---

## 3. Technologies Used

| Technology | Purpose |
|---|---|
| Oracle SQL | Relational database implementation |
| PL/SQL | Stored procedures, functions, conditional statements, and cursors |
| Neo4j | Graph database implementation |
| Cypher | Graph querying and relationship traversal |
| draw.io | ER diagram design |

---

## 4. Repository Structure

```text
blood-bank-database/
│
├── README.md
│
├── docs/
│   └── er-diagram.png
│
├── oracle/
│   ├── 01_create_tables.sql
│   ├── 02_sample_data.sql
│   ├── 03_queries.sql
│   └── 04_plsql.sql
│
└── neo4j/
    ├── 01_constraints.cypher
    ├── 02_sample_data.cypher
    ├── 03_crud.cypher
    └── 04_queries.cypher
```

### Oracle Files

| File | Description |
|---|---|
| `01_create_tables.sql` | Creates 9 tables with primary keys, foreign keys, and CHECK constraints. |
| `02_sample_data.sql` | Inserts fictional sample data. |
| `03_queries.sql` | Contains joins, aggregate functions, GROUP BY, HAVING, and subqueries. |
| `04_plsql.sql` | Demonstrates IF/ELSIF statements, cursor loops, procedures, and functions. |

### Neo4j Files

| File | Description |
|---|---|
| `01_constraints.cypher` | Creates uniqueness constraints. |
| `02_sample_data.cypher` | Inserts the same sample data used in the Oracle implementation. |
| `03_crud.cypher` | Demonstrates Create, Read, Update, and Delete operations. |
| `04_queries.cypher` | Contains Cypher equivalents of the 12 SQL queries. |

---

## 5. How to Run the Project

### A. Oracle SQL / PL/SQL

**Requirements:**
- Oracle Database
- SQL*Plus, SQL Developer, or any compatible Oracle client.

Execute the scripts in the following order:

```sql
@oracle/01_create_tables.sql
@oracle/02_sample_data.sql
@oracle/03_queries.sql
@oracle/04_plsql.sql
```

**Note:** `04_plsql.sql` executes the `issue_blood_unit` procedure, which modifies the sample data:

- Blood unit `5003` changes to `Issued`.
- Blood request `6004` changes to `Fulfilled`.

### B. Neo4j / Cypher

**Requirements:**
- Neo4j Desktop or Neo4j Community Edition.
- Neo4j version 4.1 or later (required for the `CALL {}` subqueries used in the queries).

Open Neo4j Browser and execute the following files in order:

```cypher
neo4j/01_constraints.cypher
neo4j/02_sample_data.cypher
neo4j/03_crud.cypher
neo4j/04_queries.cypher
```

**Note:** `03_crud.cypher` modifies the database by:

- Adding donor `1009`.
- Reserving blood unit `5003`.
- Deleting blood request `6005`.

Run this file before executing the queries to reproduce the same results as the original project report.

---

## 6. Oracle vs Neo4j: Comparative Analysis

One of the main objectives of this project was to understand how the same database system behaves when implemented using relational and graph database models.

| Aspect | Oracle (Relational) | Neo4j (Graph) |
|---|---|---|
| Donor-to-storage-branch traceability | Requires a 5-table JOIN | Achieved using a single MATCH pattern |
| Issuance tracking | Separate table with two foreign keys | `ISSUED_TO` relationship carrying `issue_date` |
| HAVING-style filtering | `GROUP BY ... HAVING` | `WITH` aggregation followed by `WHERE` |
| Data representation | Tables, rows, and foreign keys | Nodes, relationships, and properties |
| Best suited for | Aggregate-heavy reporting and structured queries | Deep or unpredictable relationship traversal |

### Key Observation

The implementation highlighted an important difference between relational and graph database design.

In Oracle, **Issuance** is represented as a separate table containing foreign keys referencing the blood unit and blood request.

In Neo4j, the same information can be represented directly as an `ISSUED_TO` relationship between graph nodes, with `issue_date` stored as a relationship property.

This demonstrates how graph databases can simplify relationship-heavy queries by directly representing connections between entities.

---

## 7. Learning Outcomes

Through this project, we explored:

- Relational database design and schema creation.
- Entity-Relationship modelling using Chen notation.
- Functional dependencies and BCNF normalization.
- SQL queries involving joins, aggregation, grouping, and subqueries.
- PL/SQL programming using procedures, functions, conditional statements, and cursors.
- Graph database modelling using nodes and relationships.
- Cypher queries and CRUD operations.
- Practical comparison of relational and graph database approaches.

---

## 8. Important Notes

- All sample data used in this project is fictional.
- The sample dates are from 2025.
- Consequently, the expiry-check loop in `04_plsql.sql` reports all blood units as past their expiry dates relative to the current date.
- Oracle and Neo4j use equivalent sample datasets to make query comparisons meaningful.

---

## 9. Academic Information

| Detail | Information |
|---|---|
| Project | Blood Bank Management System |
| Course Code | BACSE202 |
| Course Name | Database Systems |
| Institution | VIT Chennai |
| Implementation | Oracle SQL / PL/SQL and Neo4j / Cypher |
| Project Type | Team Project |

---

**Note:** This project was developed for academic purposes as part of the Database Systems course.
