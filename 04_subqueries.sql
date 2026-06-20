-- =====================================================================
-- TASK 4: SQL FOR DATA ANALYSIS
-- File: 04_subqueries.sql
-- Covers: Subqueries (scalar, IN, correlated, subquery in FROM clause)
-- =====================================================================

-- -----------------------------------------------------------------
-- Q1. Scalar subquery in WHERE
-- Find products priced above the AVERAGE product price
-- -----------------------------------------------------------------
SELECT product_name, category, price
FROM products
WHERE price > (SELECT AVG(price) FROM products)
ORDER BY price DESC;

-- -----------------------------------------------------------------
-- Q2. Subquery with IN
-- Find customers who have placed at least one 'Completed' order
-- -----------------------------------------------------------------
SELECT customer_id, customer_name, city
FROM customers
WHERE customer_id IN (
    SELECT DISTINCT customer_id
    FROM orders
    WHERE status = 'Completed'
);

-- -----------------------------------------------------------------
-- Q3. Subquery with NOT IN
-- Find customers who have NEVER placed an order (alternative to the
-- LEFT JOIN version shown in 03_joins.sql)
-- -----------------------------------------------------------------
SELECT customer_id, customer_name
FROM customers
WHERE customer_id NOT IN (
    SELECT DISTINCT customer_id FROM orders WHERE customer_id IS NOT NULL
);

-- -----------------------------------------------------------------
-- Q4. Correlated subquery
-- Find products priced above the AVERAGE price WITHIN their own category
-- (subquery re-evaluates for every row of the outer query -> correlated)
-- -----------------------------------------------------------------
SELECT
    p1.product_name,
    p1.category,
    p1.price
FROM products p1
WHERE p1.price > (
    SELECT AVG(p2.price)
    FROM products p2
    WHERE p2.category = p1.category
)
ORDER BY p1.category;

-- -----------------------------------------------------------------
-- Q5. Subquery in FROM clause (derived table)
-- Rank customers by total amount spent, using a derived table that
-- pre-aggregates revenue per order
-- -----------------------------------------------------------------
SELECT
    customer_id,
    customer_name,
    total_spent
FROM (
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(oi.quantity * oi.unit_price) AS total_spent
    FROM customers c
    JOIN orders o      ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id   = oi.order_id
    WHERE o.status = 'Completed'
    GROUP BY c.customer_id, c.customer_name
) AS customer_totals
ORDER BY total_spent DESC;

-- -----------------------------------------------------------------
-- Q6. Subquery with EXISTS
-- Find customers who have placed an order containing more than 1 unit
-- of any single product (bulk buyers)
-- -----------------------------------------------------------------
SELECT c.customer_id, c.customer_name
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.customer_id = c.customer_id
      AND oi.quantity > 1
);
