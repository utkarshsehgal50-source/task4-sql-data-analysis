-- =====================================================================
-- TASK 4: SQL FOR DATA ANALYSIS
-- File: 02_basic_queries.sql
-- Covers: SELECT, WHERE, ORDER BY, GROUP BY, Aggregate functions
-- =====================================================================

-- -----------------------------------------------------------------
-- Q1. Basic SELECT + WHERE
-- List all customers based in Hyderabad
-- -----------------------------------------------------------------
SELECT customer_id, customer_name, city, country
FROM customers
WHERE city = 'Hyderabad';

-- -----------------------------------------------------------------
-- Q2. SELECT + WHERE with comparison operator
-- Find all products priced above ₹1500
-- -----------------------------------------------------------------
SELECT product_name, category, price
FROM products
WHERE price > 1500;

-- -----------------------------------------------------------------
-- Q3. ORDER BY
-- List all products sorted by price, highest first
-- -----------------------------------------------------------------
SELECT product_name, category, price
FROM products
ORDER BY price DESC;

-- -----------------------------------------------------------------
-- Q4. WHERE + ORDER BY combined
-- Show all completed orders, most recent first
-- -----------------------------------------------------------------
SELECT order_id, customer_id, order_date, status
FROM orders
WHERE status = 'Completed'
ORDER BY order_date DESC;

-- -----------------------------------------------------------------
-- Q5. GROUP BY + aggregate (COUNT)
-- Count how many orders fall under each status
-- -----------------------------------------------------------------
SELECT status, COUNT(*) AS total_orders
FROM orders
GROUP BY status;

-- -----------------------------------------------------------------
-- Q6. GROUP BY + aggregate (SUM, AVG)
-- Total and average revenue generated per product category
-- (revenue = quantity * unit_price, joined through order_items->products)
-- -----------------------------------------------------------------
SELECT
    p.category,
    SUM(oi.quantity * oi.unit_price) AS total_revenue,
    ROUND(AVG(oi.quantity * oi.unit_price), 2) AS avg_revenue_per_line_item
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;

-- -----------------------------------------------------------------
-- Q7. GROUP BY + HAVING
-- Categories whose total revenue exceeds ₹5000
-- (HAVING filters on the AGGREGATED result, WHERE cannot do this)
-- -----------------------------------------------------------------
SELECT
    p.category,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.category
HAVING SUM(oi.quantity * oi.unit_price) > 5000
ORDER BY total_revenue DESC;

-- -----------------------------------------------------------------
-- Q8. Aggregate functions: COUNT, SUM, AVG, MIN, MAX together
-- Overall snapshot of the products catalog
-- -----------------------------------------------------------------
SELECT
    COUNT(*)        AS total_products,
    SUM(price)      AS sum_of_prices,
    ROUND(AVG(price), 2) AS avg_price,
    MIN(price)      AS cheapest_product,
    MAX(price)      AS most_expensive_product
FROM products;
