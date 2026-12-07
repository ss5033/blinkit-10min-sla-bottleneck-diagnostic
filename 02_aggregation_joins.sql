
-- Blinkit Delivery SLA Diagnostic
-- 02: Aggregation and Joins

-- (a1) Overall compliance using the <= 10 minute SLA
SELECT
    ROUND(SUM(within_sla) * 100.0 /
    COUNT(delivery_minutes), 2) AS overall_compliance_pct
FROM orders;


-- (a2) Overall compliance using the strict < 10 rule
SELECT
    ROUND(COUNT(*) * 100.0 /
    (SELECT COUNT(delivery_minutes) FROM orders), 2)
    AS strict_compliance_pct
FROM orders
WHERE delivery_minutes < 10;


-- (b1) Compliance by city
SELECT
    d.city,
    COUNT(o.delivery_minutes) AS delivered_orders,
    ROUND(SUM(o.within_sla) * 100.0 /
    COUNT(o.delivery_minutes), 2) AS compliance_pct
FROM orders o
INNER JOIN dark_stores d
    ON o.store_id = d.store_id
GROUP BY d.city
ORDER BY compliance_pct DESC;


-- (b2) Compliance by cluster
SELECT
    d.cluster,
    COUNT(o.delivery_minutes) AS delivered_orders,
    ROUND(SUM(o.within_sla) * 100.0 /
    COUNT(o.delivery_minutes), 2) AS compliance_pct
FROM orders o
INNER JOIN dark_stores d
    ON o.store_id = d.store_id
GROUP BY d.cluster
ORDER BY compliance_pct ASC;


-- (c) Compliance by hour band
SELECT
    h.band,
    COUNT(o.delivery_minutes) AS delivered_orders,
    ROUND(SUM(o.within_sla) * 100.0 /
    COUNT(o.delivery_minutes), 2) AS compliance_pct
FROM orders o
INNER JOIN hour_bands h
    ON STRFTIME('%H', o.order_ts) = h.hour_text
GROUP BY h.band
ORDER BY compliance_pct DESC;


-- (d) Compliance by category
-- Only categories with more than 1000 delivered orders
SELECT
    o.category,
    COUNT(o.delivery_minutes) AS delivered_orders,
    ROUND(SUM(o.within_sla) * 100.0 /
    COUNT(o.delivery_minutes), 2) AS compliance_pct
FROM orders o
WHERE o.status = 'Delivered'
GROUP BY o.category
HAVING COUNT(o.delivery_minutes) > 1000
ORDER BY compliance_pct ASC;


-- (e) Orders handled by each store
-- LEFT JOIN retains stores with zero orders
SELECT
    d.store_name,
    COUNT(o.order_id) AS orders_handled
FROM dark_stores d
LEFT JOIN orders o
    ON d.store_id = o.store_id
GROUP BY d.store_id, d.store_name
ORDER BY orders_handled ASC;
