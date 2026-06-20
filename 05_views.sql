-- =====================================================================
-- TASK 4: SQL FOR DATA ANALYSIS
-- File: 05_views.sql
-- Covers: CREATE VIEW for reusable analysis
-- =====================================================================

-- -----------------------------------------------------------------
-- VIEW 1: revenue_per_order
-- Pre-calculates total revenue for every order (header-level summary)
-- -----------------------------------------------------------------
DROP VIEW IF EXISTS revenue_per_order;
CREATE VIEW revenue_per_order AS
SELECT
    o.order_id,
    o.customer_id,
    o.order_date,
    o.status,
    SUM(oi.quantity * oi.unit_price) AS order_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, o.customer_id, o.order_date, o.status;

-- Usage:
SELECT * FROM revenue_per_order ORDER BY order_revenue DESC;


-- -----------------------------------------------------------------
-- VIEW 2: customer_revenue_summary
-- Average + total revenue per user, for COMPLETED orders only.
-- This directly answers Interview Question #3
-- (How do you calculate average revenue per user in SQL?)
-- -----------------------------------------------------------------
DROP VIEW IF EXISTS customer_revenue_summary;
CREATE VIEW customer_revenue_summary AS
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT o.order_id)              AS total_orders,
    SUM(oi.quantity * oi.unit_price)        AS total_revenue,
    ROUND(
        SUM(oi.quantity * oi.unit_price) * 1.0 / COUNT(DISTINCT o.order_id),
    2)                                       AS avg_revenue_per_order
FROM customers c
JOIN orders o       ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id    = oi.order_id
WHERE o.status = 'Completed'
GROUP BY c.customer_id, c.customer_name;

-- Usage:
SELECT * FROM customer_revenue_summary ORDER BY total_revenue DESC;

-- Average revenue PER USER across the whole platform (single number):
SELECT ROUND(AVG(total_revenue), 2) AS avg_revenue_per_user
FROM customer_revenue_summary;


-- -----------------------------------------------------------------
-- VIEW 3: category_performance
-- Category-level rollup: useful for a dashboard / BI tool to plug into
-- -----------------------------------------------------------------
DROP VIEW IF EXISTS category_performance;
CREATE VIEW category_performance AS
SELECT
    p.category,
    COUNT(oi.order_item_id)            AS items_sold,
    SUM(oi.quantity)                   AS units_sold,
    SUM(oi.quantity * oi.unit_price)   AS total_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.category;

-- Usage:
SELECT * FROM category_performance ORDER BY total_revenue DESC;
