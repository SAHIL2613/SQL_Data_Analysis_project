-- ************************
-- SECTION A : SQL BASICS
-- ************************


-- Q1. Display all columns and rows from customers table
-- ********************************************************

SELECT *
FROM customers;

-- Q2. Retrieve first_name, last_name and city
-- ********************************************************

SELECT first_name,
last_name,
city
FROM customers;

-- Q3. List all unique product categories
-- ********************************************************

SELECT DISTINCT category
FROM products;

-- Q4. Primary Keys in the Schema
-- ********************************************************

/*
Primary Keys:

customers -> customer_id
products -> product_id
orders -> order_id
order_items -> item_id

Why Primary Key is important?

1.Every record must have a unique identifier.
2.Duplicate values are not allowed.
3.NULL values are not allowed.
4.Helps establish relationships between tables.
5.Improves data integrity and consistency.
*/

-- Q5. Constraints on email column
-- ********************************************************

/*
Constraints applied on email column:

1.NOT NULL
Email cannot be empty.
2.UNIQUE
Duplicate email addresses are not allowed.

Result:
Database will throw a UNIQUE constraint violation
because the email already exists.
*/

-- Q6. Insert product with negative price
-- ********************************************************
/*
The products table contains:

CHECK(unit_price > 0)

This constraint prevents negative or zero prices.
*/

INSERT INTO products
VALUES (
209,
'Test Product',
'Electronics',
'Test Brand',
-50.00,
100
);

/*
Expected Result:

ERROR: Error Code: 3819. Check constraint 'products_chk_1' is violated.


Reason:
unit_price must be greater than 0.
The CHECK constraint prevents invalid data
from being inserted into the table.
*/
