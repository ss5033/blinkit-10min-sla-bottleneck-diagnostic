
-- Blinkit Delivery SLA Diagnostic
-- 04: Daily Trend Analysis

-- Task 5(a): Daily compliance across all 28 days

SELECT
    order_date,
    COUNT(*) AS delivered_orders,
    SUM(within_sla) AS within_sla_orders,
    ROUND(
        SUM(within_sla) * 100.0 / COUNT(*), 2
    ) AS compliance_pct
FROM orders
WHERE status = 'Delivered'
GROUP BY order_date
ORDER BY order_date;


-- Task 5(b): First 7 days of the dataset

SELECT
    ROUND(
        SUM(within_sla) * 100.0 / COUNT(*), 2
    ) AS first_7_days_pct
FROM orders
WHERE status = 'Delivered'
AND order_date BETWEEN '2026-10-05' AND '2026-10-11';


-- Task 5(c): Last 7 days of the dataset

SELECT
    ROUND(
        SUM(within_sla) * 100.0 / COUNT(*), 2
    ) AS last_7_days_pct
FROM orders
WHERE status = 'Delivered'
AND order_date BETWEEN '2026-10-26' AND '2026-11-01';
