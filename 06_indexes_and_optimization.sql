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
