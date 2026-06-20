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
