-- 1. SELECT Query
SELECT * FROM customers;

-- 2. WHERE Clause
SELECT * FROM orders WHERE order_status='Delivered';

-- 3. ORDER BY
SELECT * FROM orders ORDER BY amount DESC;

-- 4. GROUP BY
SELECT state, COUNT(*) AS total_customers FROM customers GROUP BY state;

-- 5. SUM Function
SELECT SUM(amount) AS total_sales FROM orders;

-- 6. AVG Function
SELECT AVG(amount) AS average_sales FROM orders;

-- 7. INNER JOIN
SELECT customers.customer_name, orders.product, orders.amount
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id;

-- 8. LEFT JOIN
SELECT customers.customer_name, orders.product
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id;

-- 9. Subquery
SELECT customer_id, amount
FROM orders
WHERE amount >
(SELECT AVG(amount) FROM orders);

-- 10. Create View
CREATE VIEW customer_orders AS
SELECT customers.customer_name,
orders.product,
orders.amount
FROM customers
JOIN orders
ON customers.customer_id = orders.customer_id;

-- 11. Create Index
CREATE INDEX idx_customer
ON orders(customer_id);

