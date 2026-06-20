-- =====================================================================
-- TASK 4: SQL FOR DATA ANALYSIS
-- File: 01_schema_and_data.sql
-- Purpose: Creates the Ecommerce database schema and inserts sample data
-- Database engine: SQLite3 (works the same in MySQL/PostgreSQL with
--                   minor syntax tweaks noted in comments)
-- =====================================================================

PRAGMA foreign_keys = ON;

-- ---------------------------------------------------------------------
-- 1. CUSTOMERS TABLE
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS customers;
CREATE TABLE customers (
    customer_id   INTEGER PRIMARY KEY AUTOINCREMENT,
    customer_name TEXT NOT NULL,
    email         TEXT,
    city          TEXT,
    country       TEXT,
    signup_date   DATE
);

-- ---------------------------------------------------------------------
-- 2. PRODUCTS TABLE
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS products;
CREATE TABLE products (
    product_id   INTEGER PRIMARY KEY AUTOINCREMENT,
    product_name TEXT NOT NULL,
    category      TEXT,
    price         DECIMAL(10,2) NOT NULL
);

-- ---------------------------------------------------------------------
-- 3. ORDERS TABLE
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS orders;
CREATE TABLE orders (
    order_id     INTEGER PRIMARY KEY AUTOINCREMENT,
    customer_id  INTEGER,
    order_date   DATE,
    status       TEXT,                      -- Completed / Pending / Cancelled
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- ---------------------------------------------------------------------
-- 4. ORDER_ITEMS TABLE (line items inside each order)
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS order_items;
CREATE TABLE order_items (
    order_item_id INTEGER PRIMARY KEY AUTOINCREMENT,
    order_id      INTEGER,
    product_id    INTEGER,
    quantity      INTEGER NOT NULL,
    unit_price    DECIMAL(10,2) NOT NULL,    -- price at time of order
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- =====================================================================
-- SEED DATA
-- =====================================================================

-- ---------------- CUSTOMERS (15 customers, some with NULL email/city) --
INSERT INTO customers (customer_name, email, city, country, signup_date) VALUES
('Aarav Sharma',   'aarav.sharma@email.com',   'Jaipur',     'India', '2023-01-15'),
('Priya Mehta',    'priya.mehta@email.com',    'Mumbai',     'India', '2023-02-20'),
('Rohan Gupta',    NULL,                       'Delhi',      'India', '2023-03-05'),
('Sneha Iyer',     'sneha.iyer@email.com',     'Bangalore',  'India', '2023-03-18'),
('Vikram Singh',   'vikram.singh@email.com',   NULL,         'India', '2023-04-02'),
('Ananya Rao',     'ananya.rao@email.com',     'Hyderabad',  'India', '2023-04-22'),
('Karan Malhotra', 'karan.malhotra@email.com', 'Chandigarh', 'India', '2023-05-10'),
('Neha Kapoor',    NULL,                       'Pune',       'India', '2023-05-28'),
('Arjun Reddy',    'arjun.reddy@email.com',    'Hyderabad',  'India', '2023-06-14'),
('Ishita Desai',   'ishita.desai@email.com',   'Ahmedabad',  'India', '2023-07-01'),
('Manish Kumar',   'manish.kumar@email.com',   'Lucknow',    'India', '2023-07-19'),
('Divya Nair',     'divya.nair@email.com',     'Kochi',      'India', '2023-08-03'),
('Siddharth Joshi','siddharth.joshi@email.com',NULL,         'India', '2023-08-25'),
('Pooja Verma',    'pooja.verma@email.com',    'Jaipur',     'India', '2023-09-09'),
('Rahul Bose',     'rahul.bose@email.com',     'Kolkata',    'India', '2023-09-30');

-- ---------------- PRODUCTS (12 products across 4 categories) ----------
INSERT INTO products (product_name, category, price) VALUES
('Wireless Mouse',        'Electronics', 799.00),
('Mechanical Keyboard',   'Electronics', 2999.00),
('USB-C Charger',         'Electronics', 999.00),
('Bluetooth Earbuds',     'Electronics', 1999.00),
('Cotton T-Shirt',        'Apparel',     499.00),
('Denim Jeans',           'Apparel',     1599.00),
('Running Shoes',         'Footwear',    2499.00),
('Leather Wallet',        'Accessories', 899.00),
('Sunglasses',            'Accessories', 1299.00),
('Yoga Mat',              'Fitness',     699.00),
('Dumbbell Set 10kg',     'Fitness',     1899.00),
('Office Chair',          'Furniture',   5499.00);

-- ---------------- ORDERS (20 orders, mixed statuses & dates) ----------
INSERT INTO orders (customer_id, order_date, status) VALUES
(1,  '2024-01-05', 'Completed'),
(2,  '2024-01-08', 'Completed'),
(1,  '2024-01-15', 'Completed'),
(3,  '2024-01-20', 'Cancelled'),
(4,  '2024-02-02', 'Completed'),
(5,  '2024-02-10', 'Pending'),
(2,  '2024-02-14', 'Completed'),
(6,  '2024-02-18', 'Completed'),
(7,  '2024-03-01', 'Completed'),
(8,  '2024-03-05', 'Cancelled'),
(9,  '2024-03-10', 'Completed'),
(1,  '2024-03-15', 'Completed'),
(10, '2024-03-20', 'Completed'),
(11, '2024-04-01', 'Pending'),
(4,  '2024-04-05', 'Completed'),
(12, '2024-04-10', 'Completed'),
(13, '2024-04-15', 'Completed'),
(2,  '2024-04-20', 'Completed'),
(14, '2024-05-01', 'Completed'),
(6,  '2024-05-05', 'Completed');

-- ---------------- ORDER_ITEMS (line items for the orders above) ------
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 2, 799.00),
(1, 3, 1, 999.00),
(2, 5, 3, 499.00),
(3, 2, 1, 2999.00),
(4, 7, 1, 2499.00),
(5, 4, 2, 1999.00),
(6, 10, 1, 699.00),
(7, 6, 2, 1599.00),
(7, 9, 1, 1299.00),
(8, 11, 1, 1899.00),
(9, 12, 1, 5499.00),
(10, 5, 1, 499.00),
(11, 1, 1, 799.00),
(11, 8, 1, 899.00),
(12, 4, 1, 1999.00),
(12, 3, 1, 999.00),
(13, 7, 2, 2499.00),
(14, 9, 1, 1299.00),
(15, 2, 1, 2999.00),
(15, 1, 1, 799.00),
(16, 6, 1, 1599.00),
(17, 10, 2, 699.00),
(17, 11, 1, 1899.00),
(18, 5, 4, 499.00),
(19, 12, 1, 5499.00),
(20, 4, 1, 1999.00),
(20, 8, 2, 899.00);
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
-- =====================================================================
-- TASK 4: SQL FOR DATA ANALYSIS
-- File: 06_indexes_and_optimization.sql
-- Covers: Indexes + query optimization technique (EXPLAIN QUERY PLAN)
-- =====================================================================

-- -----------------------------------------------------------------
-- STEP 1: Check the query plan BEFORE adding any index
-- A frequent lookup pattern: "find all orders for a given customer"
-- Without an index, SQLite has to SCAN the entire orders table.
-- -----------------------------------------------------------------
EXPLAIN QUERY PLAN
SELECT * FROM orders WHERE customer_id = 4;
-- Expected output (before index): SCAN orders


-- -----------------------------------------------------------------
-- STEP 2: Create indexes on columns frequently used in
-- WHERE clauses, JOIN conditions, and ORDER BY
-- -----------------------------------------------------------------

-- Foreign key columns used constantly in JOINs:
CREATE INDEX IF NOT EXISTS idx_orders_customer_id      ON orders(customer_id);
CREATE INDEX IF NOT EXISTS idx_order_items_order_id     ON order_items(order_id);
CREATE INDEX IF NOT EXISTS idx_order_items_product_id   ON order_items(product_id);

-- Columns frequently filtered/sorted on:
CREATE INDEX IF NOT EXISTS idx_orders_status            ON orders(status);
CREATE INDEX IF NOT EXISTS idx_orders_order_date         ON orders(order_date);
CREATE INDEX IF NOT EXISTS idx_products_category         ON products(category);

-- Composite index: speeds up queries that filter by customer AND status
-- together (e.g. "this customer's completed orders")
CREATE INDEX IF NOT EXISTS idx_orders_customer_status
    ON orders(customer_id, status);


-- -----------------------------------------------------------------
-- STEP 3: Re-run the same query plan AFTER indexing
-- Now SQLite should use the index instead of a full table scan
-- -----------------------------------------------------------------
EXPLAIN QUERY PLAN
SELECT * FROM orders WHERE customer_id = 4;
-- Expected output (after index): SEARCH orders USING INDEX idx_orders_customer_id (customer_id=?)


-- -----------------------------------------------------------------
-- STEP 4: Verify index usage on the JOIN-heavy analysis query too
-- -----------------------------------------------------------------
EXPLAIN QUERY PLAN
SELECT c.customer_name, SUM(oi.quantity * oi.unit_price) AS revenue
FROM customers c
JOIN orders o       ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id    = oi.order_id
WHERE o.status = 'Completed'
GROUP BY c.customer_name;


-- -----------------------------------------------------------------
-- STEP 5: List all indexes that exist on the database
-- (useful to confirm what was created, and to audit unused indexes
--  later -- too many indexes slow down INSERT/UPDATE operations)
-- -----------------------------------------------------------------
SELECT name, tbl_name, sql
FROM sqlite_master
WHERE type = 'index'
  AND sql IS NOT NULL;  -- excludes auto-created PK indexes
