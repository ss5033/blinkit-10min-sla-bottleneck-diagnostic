
-- Blinkit Delivery SLA Diagnostic
-- 01: SQL Foundations

-- (a) WHERE: Stores located in Mumbai
SELECT *
FROM dark_stores
WHERE city = 'Mumbai';


-- (b) DISTINCT: List of unique clusters
SELECT DISTINCT cluster
FROM dark_stores
ORDER BY cluster;


-- (c) LIKE: Store names beginning with Powai
SELECT *
FROM dark_stores
WHERE store_name LIKE 'Powai%';


-- (d) ORDER BY and LIMIT: Five slowest delivered orders
SELECT order_id, delivery_minutes
FROM orders
WHERE status = 'Delivered'
ORDER BY delivery_minutes DESC, order_id ASC
LIMIT 5;


-- (e) BETWEEN: Orders delivered in 11 to 15 minutes
SELECT order_id, delivery_minutes
FROM orders
WHERE delivery_minutes BETWEEN 11 AND 15;


-- (f) IS NULL: Orders without delivery time
SELECT *
FROM orders
WHERE delivery_minutes IS NULL;


-- (g) Column alias: Minutes exceeding the 10-minute SLA
SELECT
    order_id,
    delivery_minutes,
    delivery_minutes - 10 AS minutes_over_sla
FROM orders
WHERE status = 'Delivered';
