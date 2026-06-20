-- ***************************************
-- SECTION D : JOINS & RELATIONSHIPS
-- ***************************************


-- Q19. Write an INNER JOIN query to display each order along with the customers
-- first_name and last_name. Show: order_id, order_date, first_name, last_name, total_amount. 
-- ********************************************************************************************

SELECT o.order_id,
o.order_date,
c.first_name,
c.last_name,
o.total_amount
FROM orders o
INNER JOIN customers c
ON o.customer_id = c.customer_id;



-- Q20. Using a LEFT JOIN, list ALL customers and their orders (if any). 
-- Customers with no orders should still appear with NULL values for order columns. 
-- ********************************************************************************************

SELECT c.customer_id,
c.first_name,
c.last_name,
o.order_id,
o.order_date,
o.status
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;



-- Q21. Write a query using JOINs across three tables (orders → order_items → products) to show:
--  order_id, product_name, quantity, unit_price, and discount_pct for each order item.
-- ******************************************************************************************** 

SELECT o.order_id,
p.product_name,
oi.quantity,
oi.unit_price,
oi.discount_pct
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id;



-- Q22. Explain the difference between LEFT JOIN and RIGHT JOIN with an example from this schema.
--  When would you use a FULL OUTER JOIN? 
-- ********************************************************************************************


/*
LEFT JOIN:
Returns all records from the left table and
matching records from the right table.



RIGHT JOIN:
Returns all records from the right table and
matching records from the left table.



FULL OUTER JOIN:
Returns:

All matching rows
All unmatched rows from left table
All unmatched rows from right table

Useful when we want to identify missing or
unmatched records from both tables.
*/

-- Q23. Identify all Foreign Key relationships in the schema.
--  Explain what would happen if you tried to insert an order with customer_id = 999 (which doesn't exist in customers). 
-- ********************************************************************************************************************

/*
Foreign Keys From this Schema :

1.orders.customer_id REFERENCES customers.customer_id
2.order_items.order_id REFERENCES orders.order_id
3.order_items.product_id REFERENCES products.product_id

Purpose:
Foreign Keys helps to connect tables or establish reltaionship among tables
*/

-- example
INSERT INTO orders
VALUES (
1011,
999,
'2024-09-01',
'Pending',
1000.00
);

-- Result:
-- __________
-- Cannot add or update a child row: a foreign key constraint fails

/*
Reason:
customer_id = 999 does not exist in
customers table.

The Foreign Key constraint prevents the
insert and protects data consistency.
*/




