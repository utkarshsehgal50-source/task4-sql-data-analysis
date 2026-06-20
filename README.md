# Task 4: SQL for Data Analysis

**Internship:** Data Analyst Internship (DataX Labs)
**Objective:** Use SQL queries to extract and analyze data from a database.

## Tools Used
- **SQLite3** (free, serverless, no installation hassle — chosen as the free alternative to MySQL/PostgreSQL)
- DB Browser for SQLite / `sqlite3` CLI for running queries

## Dataset
A custom-built **Ecommerce SQL Database** (since no specific dataset was mandated, I built a realistic relational e-commerce schema):

| Table | Description | Rows |
|---|---|---|
| `customers` | Customer details (name, email, city, country, signup date) | 15 |
| `products` | Product catalog (name, category, price) | 12 |
| `orders` | Order header (customer, date, status) | 20 |
| `order_items` | Line items per order (product, quantity, price at time of sale) | 27 |

The schema intentionally includes **NULL values** (missing emails/cities) and **edge cases** (a customer with zero orders, mixed order statuses: Completed/Pending/Cancelled) to make the queries realistic.

## Project Structure
```
.
├── 01_schema_and_data.sql         # Creates tables + inserts sample data
├── 02_basic_queries.sql           # SELECT, WHERE, ORDER BY, GROUP BY, aggregates
├── 03_joins.sql                   # INNER JOIN, LEFT JOIN, RIGHT JOIN
├── 04_subqueries.sql              # Scalar, correlated, IN/NOT IN, EXISTS, derived tables
├── 05_views.sql                   # CREATE VIEW for reusable analysis
├── 06_indexes_and_optimization.sql# CREATE INDEX + EXPLAIN QUERY PLAN
├── ecommerce.db                   # The built SQLite database (after running script 1)
├── generate_screenshots.py        # Script used to render the screenshot images
├── screenshots/                   # Output screenshots of key queries
└── README.md
```

## How to Run
```bash
# 1. Build the database
sqlite3 ecommerce.db < 01_schema_and_data.sql

# 2. Run any analysis file, e.g.
sqlite3 -header -column ecommerce.db < 02_basic_queries.sql
sqlite3 -header -column ecommerce.db < 03_joins.sql
sqlite3 -header -column ecommerce.db < 04_subqueries.sql
sqlite3 -header -column ecommerce.db < 05_views.sql
sqlite3 -header -column ecommerce.db < 06_indexes_and_optimization.sql
```

## What Each File Demonstrates

**`02_basic_queries.sql`**
- Filtering with `WHERE` (by city, price threshold)
- Sorting with `ORDER BY` (ascending/descending)
- Aggregating with `GROUP BY` + `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`
- Filtering aggregated results with `HAVING` (different from `WHERE`)

**`03_joins.sql`**
- `INNER JOIN` across 2 and 3 tables (orders ↔ customers ↔ products)
- `LEFT JOIN` to find customers with **zero orders** (an important real-world pattern: "what's missing")
- `RIGHT JOIN` (native support in modern SQLite) + the classic LEFT-JOIN-with-swapped-tables trick that works on every SQL engine, even those without `RIGHT JOIN`

**`04_subqueries.sql`**
- Scalar subquery (products priced above the overall average)
- Subquery with `IN` / `NOT IN` (customers who have/haven't ordered)
- **Correlated subquery** (products priced above the average *within their own category* — re-evaluates per row)
- Subquery in the `FROM` clause (derived table) to rank customers by total spend
- `EXISTS` subquery (customers who bought more than 1 unit of something)

**`05_views.sql`**
- `revenue_per_order` — pre-aggregated revenue per order
- `customer_revenue_summary` — total + **average revenue per user** (answers Interview Q3 directly)
- `category_performance` — category-level rollup, ready to plug into a BI dashboard

**`06_indexes_and_optimization.sql`**
- Creates indexes on foreign keys and frequently filtered columns
- Uses `EXPLAIN QUERY PLAN` to show the *before* (`SCAN orders` — full table scan) vs *after* (`SEARCH orders USING INDEX idx_orders_customer_id` — index lookup) — see `screenshots/04_index_optimization.png`

## Screenshots
See the `screenshots/` folder:
1. `01_left_join_output.png` — LEFT JOIN showing a customer with no orders
2. `02_groupby_revenue.png` — Revenue by category (GROUP BY + aggregates)
3. `03_view_customer_revenue.png` — Output of the `customer_revenue_summary` view
4. `04_index_optimization.png` — `EXPLAIN QUERY PLAN` before vs. after indexing
5. `05_subquery_above_avg.png` — Subquery filtering products above average price

---

## Interview Questions & Answers

### 1. What is the difference between WHERE and HAVING?
`WHERE` filters **individual rows** before any grouping happens, and it cannot reference aggregate functions. `HAVING` filters **groups** after `GROUP BY` has produced aggregated results, so it's the only clause that can filter on things like `SUM()` or `COUNT()`. For example, `WHERE price > 1000` filters rows, but to find categories whose *total* revenue exceeds 5000, you need `HAVING SUM(revenue) > 5000`.

### 2. What are the different types of joins?
- **INNER JOIN** — returns only rows that have matching values in both tables.
- **LEFT (OUTER) JOIN** — returns all rows from the left table, plus matched rows from the right table; unmatched right-side columns become `NULL`.
- **RIGHT (OUTER) JOIN** — the mirror of LEFT JOIN; all rows from the right table, with `NULL`s for non-matches on the left.
- **FULL (OUTER) JOIN** — returns all rows from both tables, matched where possible, `NULL` where not (not natively supported in older SQLite/MySQL — simulated with a `UNION` of LEFT and RIGHT joins).
- **SELF JOIN** — a table joined to itself, useful for hierarchical or comparative data (e.g., comparing employees to their managers in the same table).
- **CROSS JOIN** — returns the Cartesian product of both tables (every row paired with every row).

### 3. How do you calculate average revenue per user in SQL?
Sum each user's total revenue first, then average across users — not the other way around. The pattern is: join orders to order_items to compute each order's revenue, group by customer to get each customer's total revenue, then average that result. In this project, the `customer_revenue_summary` view does exactly this:
```sql
SELECT c.customer_id, SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id;
-- then: SELECT AVG(total_revenue) FROM (the query above)
```

### 4. What are subqueries?
A subquery is a query nested inside another query, used to compute an intermediate result. They can appear in `SELECT`, `FROM`, `WHERE`, or `HAVING`. There are two main kinds:
- **Non-correlated** — runs once, independently of the outer query (e.g., `WHERE price > (SELECT AVG(price) FROM products)`).
- **Correlated** — references a column from the outer query, so it re-runs once per outer row (e.g., comparing each product's price to the average price *within its own category*).

### 5. How do you optimize a SQL query?
- Add **indexes** on columns used in `WHERE`, `JOIN`, and `ORDER BY` clauses (demonstrated in `06_indexes_and_optimization.sql`).
- Avoid `SELECT *` — only fetch the columns you need.
- Use `EXPLAIN` / `EXPLAIN QUERY PLAN` to check whether the engine is doing a full table scan vs. an index lookup.
- Filter as early as possible (`WHERE` before aggregation) to reduce the number of rows the engine has to process.
- Avoid unnecessary subqueries/correlated subqueries when a `JOIN` would do the same job more efficiently.
- Keep composite indexes ordered by the most selective column first, and avoid creating indexes you don't actually query on (extra indexes slow down `INSERT`/`UPDATE`).

### 6. What is a view in SQL?
A view is a **saved, named SQL query** that behaves like a virtual table — it doesn't store data itself, but re-runs its underlying query whenever you `SELECT` from it. Views are useful for reusing complex logic without rewriting it every time, simplifying access for downstream tools/dashboards, and restricting which columns/rows certain users can see. This project uses views for revenue-per-order, customer revenue summaries, and category performance rollups.

### 7. How would you handle null values in SQL?
- Use `IS NULL` / `IS NOT NULL` to test for nulls (never `= NULL`, which always evaluates to unknown).
- Use `COALESCE(column, default_value)` (or `IFNULL` in SQLite/MySQL) to substitute a fallback value.
- Be careful with aggregates: `COUNT(column)` skips nulls, but `COUNT(*)` counts all rows regardless.
- Use `LEFT JOIN ... WHERE x.id IS NULL` to find "missing" relationships (e.g., customers with no orders, as shown in this project).
- Decide whether nulls should be excluded, replaced, or specifically reported on — the right handling depends on whether "unknown" is meaningfully different from "zero" or "none" in your business context.
