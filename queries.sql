-- WHERE

-- 1
SELECT *
FROM orders
WHERE status = 'аяқталды';

-- 2
SELECT *
FROM orders
WHERE status = 'тасталған';

-- 3
SELECT * FROM orders
WHERE total_amount > 500000;

-- 4
SELECT * FROM customers
WHERE registration_date > '2025-01-01';

-- 5
SELECT * FROM products
WHERE price > 300000;

-- GROUP BY + HAVING

-- 6
SELECT customer_id,
SUM(total_amount)
FROM orders
GROUP BY customer_id
HAVING SUM(total_amount) > 1000000;

-- 7
SELECT customer_id,
COUNT(*)
FROM orders
GROUP BY customer_id
HAVING COUNT(*) > 5;

-- 8
SELECT status,
COUNT(*)
FROM orders
GROUP BY status
HAVING COUNT(*) > 100;

-- 9
SELECT category_id,
COUNT(*)
FROM products
GROUP BY category_id
HAVING COUNT(*) > 1;

-- 10
SELECT category_id,
AVG(price)
FROM products
GROUP BY category_id
HAVING AVG(price) > 250000;

-- JOIN

-- 11
SELECT c.first_name,
o.order_id
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id;

-- 12
SELECT p.product_name,
c.category_name
FROM products p
JOIN categories c
ON p.category_id = c.category_id;

-- 13
SELECT o.order_id,
o.total_amount,
c.first_name
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id;

-- 14
SELECT oi.order_id,
p.product_name
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id;

-- 15
SELECT p.product_name,
oi.quantity
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id;

-- 16
SELECT c.customer_id,
o.status
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id;

-- 17
SELECT p.product_name,
c.category_name
FROM products p
JOIN categories c
ON p.category_id = c.category_id;

-- 18
SELECT o.order_id,
o.order_date,
c.first_name
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id;

-- 19
SELECT p.product_name,
p.price,
c.category_name
FROM products p
JOIN categories c
ON p.category_id = c.category_id;

-- 20
SELECT oi.quantity,
p.product_name
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id;

-- терезелік функциялар

-- 21
SELECT order_id,
total_amount,
SUM(total_amount) OVER() AS total_sales
FROM orders;

-- 22
SELECT order_id,
total_amount,
AVG(total_amount) OVER() AS avg_sales
FROM orders;

-- 23
SELECT product_name,
COUNT(*) OVER() AS total_products
FROM products;

-- 24
SELECT customer_id,
total_amount,
SUM(total_amount) OVER(
PARTITION BY customer_id
) AS customer_ltv
FROM orders;

-- 25
SELECT customer_id,
total_amount,
AVG(total_amount) OVER(
PARTITION BY customer_id
) AS avg_customer_order
FROM orders;

-- SUBQUERY + CTE

-- 26
SELECT *
FROM orders
WHERE total_amount >
(
SELECT AVG(total_amount)
FROM orders
);

-- 27
WITH customer_sum AS (
SELECT customer_id,
SUM(total_amount) AS total_spent
FROM orders
GROUP BY customer_id
)
SELECT *
FROM customer_sum;

-- 28
WITH abandoned_orders AS (
SELECT *
FROM orders
WHERE status = 'тасталған'
)
SELECT *
FROM abandoned_orders;

-- 29
SELECT *
FROM products
WHERE price >
(
SELECT AVG(price)
FROM products
);

-- 30
WITH expensive_products AS (
SELECT *
FROM products
WHERE price > 300000
)
SELECT *
FROM expensive_products;