-- =====================================================================
-- TASK 4: SQL FOR DATA ANALYSIS
-- File: 03_joins.sql
-- Covers: INNER JOIN, LEFT JOIN, RIGHT JOIN
-- Note: SQLite added RIGHT JOIN support in v3.39+. We also show the
--       classic LEFT JOIN-with-swapped-tables trick, which is how
--       RIGHT JOIN is simulated in older SQLite / some engines.
-- =====================================================================

-- -----------------------------------------------------------------
-- Q1. INNER JOIN
-- Get order details with customer names (only matching rows)
-- -----------------------------------------------------------------
SELECT
    o.order_id,
    c.customer_name,
    o.order_date,
    o.status
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
ORDER BY o.order_date;

-- -----------------------------------------------------------------
-- Q2. INNER JOIN across 3 tables
-- Full line-item detail: which customer bought which product, when
-- -----------------------------------------------------------------
SELECT
    c.customer_name,
    p.product_name,
    oi.quantity,
    oi.unit_price,
    (oi.quantity * oi.unit_price) AS line_total,
    o.order_date
FROM order_items oi
INNER JOIN orders o    ON oi.order_id   = o.order_id
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN products p  ON oi.product_id = p.product_id
ORDER BY o.order_date;

-- -----------------------------------------------------------------
-- Q3. LEFT JOIN
-- List every customer and their orders -- INCLUDING customers who
-- have never placed an order (their order columns show NULL)
-- -----------------------------------------------------------------
SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.order_date,
    o.status
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
ORDER BY c.customer_id;

-- -----------------------------------------------------------------
-- Q4. LEFT JOIN + filter for "no match" rows
-- Find customers who have NEVER placed an order
-- -----------------------------------------------------------------
SELECT
    c.customer_id,
    c.customer_name
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- -----------------------------------------------------------------
-- Q5. RIGHT JOIN
-- List every product and its order line items -- INCLUDING products
-- that have NEVER been ordered (their order columns show NULL)
-- Written as a RIGHT JOIN (orders/order_items is the "left" table,
-- products is the "right" table we want to keep fully).
-- -----------------------------------------------------------------
SELECT
    p.product_id,
    p.product_name,
    oi.order_id,
    oi.quantity
FROM order_items oi
RIGHT JOIN products p ON oi.product_id = p.product_id
ORDER BY p.product_id;

-- -----------------------------------------------------------------
-- Q5b. Same result using LEFT JOIN with tables swapped
-- (Portable version -- works on every SQL engine, even those without
--  native RIGHT JOIN support)
-- -----------------------------------------------------------------
SELECT
    p.product_id,
    p.product_name,
    oi.order_id,
    oi.quantity
FROM products p
LEFT JOIN order_items oi ON oi.product_id = p.product_id
ORDER BY p.product_id;

-- -----------------------------------------------------------------
-- Q6. Find products that have NEVER been ordered
-- (using the RIGHT/LEFT join above + NULL check)
-- -----------------------------------------------------------------
SELECT
    p.product_id,
    p.product_name,
    p.category
FROM products p
LEFT JOIN order_items oi ON oi.product_id = p.product_id
WHERE oi.order_item_id IS NULL;
