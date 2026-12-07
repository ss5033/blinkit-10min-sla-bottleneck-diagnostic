
-- Blinkit Delivery SLA Diagnostic
-- Database Verification

-- 1. Total number of dark stores
SELECT COUNT(*) AS total_stores
FROM dark_stores;
-- Result: 13

-- 2. Total number of hour bands
SELECT COUNT(*) AS total_hour_bands
FROM hour_bands;
-- Result: 17

-- 3. Total number of orders
SELECT COUNT(*) AS total_orders
FROM orders;
-- Result: 6000

-- 4. Order count by status
SELECT status, COUNT(*) AS order_count
FROM orders
GROUP BY status
ORDER BY status;

-- Results:
-- Cancelled | 384
-- Delivered | 5616
