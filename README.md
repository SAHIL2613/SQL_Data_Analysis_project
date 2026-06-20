# SQL Data Analysis Assignment

## Celebal Summer Internship 2026

### Objective

The objective of this assignment is to perform SQL-based data analysis on an e-commerce dataset using filtering, aggregation, joins, constraints, indexing, and transaction management concepts.



## Database Schema

The database consists of the following four tables:

1. customers
2. products
3. orders
4. order_items

### Table Relationships

* Each customer can place multiple orders.
* Each order belongs to one customer.
* Each order can contain multiple products.
* Each product can appear in multiple orders.

Foreign keys were used to maintain referential integrity between tables.



## Project Structure


sql-assignment/
│
├─ schema.sql
├─ sample_data.sql
├─ validation_queries.sql
├─ README.md
│
├─  Section_A/
│   └── basic_select_and_constraints.sql
│
├─ Section_B/
│   └── filtering_where_and_indexes.sql
│
├─ Section_C/
│   └── aggregation_and_reporting.sql
│
├─ Section_D/
│   └── joins_and_foreign_keys.sql
│
└─Section_E/ 
. |─ case_statements_and_transactions.sql


## Setup Instructions

### Step 1: Create Database

CREATE DATABASE shopease_sales_db ;
USE shopease_sales_db;


### Step 2: Create Tables

Execute the contents of:

schema.sql

This file creates:

* customers
* products
* orders
* order_items

along with required indexes and constraints.

### Step 3: Load Sample Data

Execute:

sample_data.sql

to populate all tables with sample records.

### Step 4: Validate Data

Run:

validation_queries.sql

to verify:

* Record counts
* Table contents
* Data integrity checks

### Step 5: Execute Assignment Queries

Run the SQL files in the following order:

1. Section_A/basic_select_and_constraints.sql
2. Section_B/filtering_where_and_indexes.sql
3. Section_C/aggregation_and_reporting.sql
4. Section_D/joins_and_foreign_keys.sql
5. Section_E/case_statements_and_transactions.sql

---


### Section A – SQL Basics

* SELECT statements
* DISTINCT
* Primary Keys
* Constraints


### Section B – Filtering & Optimization

* WHERE clause
* AND / OR conditions
* Date filtering
* Indexes
* SARGable queries

### Section C – Aggregation & Reporting

* COUNT()
* SUM()
* AVG()
* MIN()
* MAX()
* GROUP BY
* HAVING

### Section D – Joins & Relationships

* INNER JOIN
* LEFT JOIN
* Foreign Keys
* Referential Integrity

### Section E – Advanced SQL

* CASE statements
* Conditional aggregation
* Transactions
* ACID properties




## Insights and Findings

After running the queries and analyzing the data, I observed the following:

1. Most of the orders were successfully delivered, while only a few orders were in Pending, Shipped, or Cancelled status.

2. The Electronics category contains some of the highest-priced products in the dataset and contributes significantly to overall sales.

3. Some customers have placed more than one order, which shows repeat purchases.

4. The average price of products varies across categories, with Clothing and Electronics having higher average prices than Home products.

5. Aggregation queries helped in understanding sales trends and category-wise performance.

6. Join operations made it easy to combine customer, order, and product information for reporting purposes.

7. Validation queries confirmed that the data was loaded correctly and table relationships were maintained through foreign keys.

8. Using indexes on frequently searched columns can improve query performance when working with larger datasets.


## Key Learnings

During this assignment I learned:

* How relational databases are structured.
* How primary and foreign keys create relationships between tables.
* How filtering and aggregation are used for business reporting.
* How joins combine data from multiple tables.
* How indexes improve query performance.
* How transactions ensure data consistency.
* The importance of ACID properties in database systems.

---

## Validation Summary

After loading the data successfully:

| Table       | Records |
| ----------- | ------- |
| customers   | 8       |
| products    | 8       |
| orders      | 10      |
| order_items | 15      |

---

## Tools Used

* MySQL Workbench
* SQL

---

## Author

 Md Sahil Ansari

Celebal Summer Internship 2026
