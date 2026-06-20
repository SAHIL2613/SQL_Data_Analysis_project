-- ***************************************
-- SECTION B : FILTERING AND OPTIMIZATION
-- ***************************************


-- Q7. Retrieve all orders with status = 'Delivered'
-- *************************************************

SELECT *
FROM orders
WHERE status = 'Delivered';


-- Q8. Find Electronics products with price > ₹2000
-- *************************************************

SELECT *
FROM products
WHERE category = 'Electronics'
AND unit_price > 2000;

-- Q9. Customers from Maharashtra who joined in 2024
-- *************************************************

SELECT *
FROM customers
WHERE state = 'Maharashtra'
AND join_date BETWEEN '2024-01-01' AND '2024-12-31';

-- Q10. Orders between 2024-08-10 and 2024-08-25
-- excluding cancelled orders
-- *************************************************

SELECT *
FROM orders
WHERE order_date BETWEEN '2024-08-10' AND '2024-08-25'
AND status = 'Cancelled';

-- Q11. Explain idx_orders_date Index
-- *************************************************

/*
idx_orders_date is an index created on the order_date column.

Purpose:
1.Speeds up searches based on order_date.
2.Reduces the number of rows scanned.
3.Improves filtering, sorting, and range queries.

Without the index:
Database may scan the entire table.

With the index:
Database can directly locate matching dates,
resulting in faster query execution.

*/

-- Q12. SARGable Query Example
-- *************************************************

-- Non-SARGable Query:
SELECT *
FROM customers
WHERE YEAR(join_date) = 2024;

/*
Problem of using Non-SARgable query:
Applying YEAR() on the column prevents efficient
index usage because the function must be applied
to every row before filtering. this make indexing unused.
*/

-- Index-Friendly (SARGable) Version
SELECT *
FROM customers
WHERE join_date >= '2024-01-01'
AND join_date < '2025-01-01';

/*
Benefits of using Index-Friendly SARGable query :

Allows the database to use an index on join_date.
Faster performance on large tables.
More efficient range scan.
*/




