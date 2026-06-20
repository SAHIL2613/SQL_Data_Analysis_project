-- ***************************************
-- SECTION D : JOINS & RELATIONSHIPS
-- ***************************************

-- Q24. Write a query using CASE to classify products into price tiers: 
-- • 'Budget'    → unit_price < 1000 
-- • 'Mid-Range' → unit_price BETWEEN 1000 AND 3000 
-- • 'Premium'   → unit_price > 3000 
-- Display: product_name, unit_price, price_tier. 
-- ********************************************************************************************* 

SELECT product_name,
unit_price,
CASE
WHEN unit_price < 1000 THEN 'Budget'
WHEN unit_price BETWEEN 1000 AND 3000 THEN 'Mid-Range'
ELSE 'Premium'
END AS price_tier
FROM products;



-- Q25. Using a CASE statement inside an aggregate function, count how many orders are 'Delivered' vs 'Not Delivered' (all other statuses).
--  Display the result in a single row. 
-- ********************************************************************************************* ****************************************

SELECT
SUM(
CASE
WHEN status = 'Delivered' THEN 1
ELSE 0
END
) AS delivered_orders,
SUM(
    CASE
        WHEN status != 'Delivered' THEN 1
        ELSE 0
    END
) AS not_delivered_orders

FROM orders;




-- Q26. Explain each letter of ACID: 
-- •	A – Atomicity 
-- •	C – Consistency 
-- •	I – Isolation 
-- •	D – Durability 
-- Give a real-world example (e.g., bank transfer) showing why each property is important. 
-- ********************************************************************************************* 

/*
A - Atomicity

A transaction is treated as a single unit.
Either all operations succeed or none succeed.

Example:
Money is deducted from Account A and added
to Account B. If one step fails, everything
is rolled back.

C - Consistency

A transaction must move the database from
one valid state to another valid state.

Example:
Foreign key and check constraints remain valid
before and after the transaction.

I - Isolation

Multiple transactions should not interfere
with each other.

Example:
Two users placing orders simultaneously should
not corrupt inventory counts.

D - Durability

Once a transaction is committed, the changes
are permanently stored.

Example:
After a successful bank transfer, the updated
balance remains saved even if the system crashes.
*/

-- Q27. Write a SQL transaction that does the following atomically: 
-- 1.	Insert a new order (order_id=1011, customer_id=102, today's date, 'Pending', 1598.00) 
-- 2.	Insert two order items for that order 
-- 3.	Update the stock_qty of the purchased products 
-- 4.	If any step fails, ROLLBACK the entire transaction. Otherwise, COMMIT. Write the complete BEGIN...COMMIT/ROLLBACK block. 
-- ********************************************************************************************* ********************************

-- Step 1 : Insert New Order

INSERT INTO orders
(order_id, customer_id, order_date, status, total_amount)
VALUES
(1011, 102, CURDATE(), 'Pending', 1598.00);

-- Step 2 : Insert Order Items

 INSERT INTO order_items
(item_id, order_id, product_id, quantity, unit_price, discount_pct)
VALUES
(5016, 1011, 206, 1, 1299.00, 0),
(5017, 1011, 208, 1, 599.00, 0);

-- Step 3 : Update Inventory

UPDATE products
SET stock_qty = stock_qty - 1
WHERE product_id IN(206,208);

-- Step 4 : Save Changes

COMMIT;
-- it saves changes into db 

/*
If any statement fails before COMMIT,
execute:

rollback because This restores the database to its state but 
before doing the commit 
*/
ROLLBACK;
-- as zero effected because autocommit was one 
