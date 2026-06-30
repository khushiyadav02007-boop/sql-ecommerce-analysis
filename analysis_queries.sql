-- ============================================================
-- analysis_queries.sql
-- 10 business questions answered using SQL.
-- Run schema.sql and sample_data.sql FIRST.
-- ============================================================

USE ecommerce_analysis;

-- ────────────────────────────────────────────────────────────
-- Q1: What is the total revenue generated?
-- Concepts used: JOIN, aggregate function (SUM)
-- ────────────────────────────────────────────────────────────
SELECT
    SUM(oi.quantity * p.price) AS total_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id;


-- ────────────────────────────────────────────────────────────
-- Q2: What is the total revenue per country?
-- Concepts used: Multiple JOINs, GROUP BY, ORDER BY
-- ────────────────────────────────────────────────────────────
SELECT
    c.country,
    SUM(oi.quantity * p.price) AS revenue
FROM order_items oi
JOIN orders o     ON oi.order_id = o.order_id
JOIN customers c  ON o.customer_id = c.customer_id
JOIN products p   ON oi.product_id = p.product_id
GROUP BY c.country
ORDER BY revenue DESC;


-- ────────────────────────────────────────────────────────────
-- Q3: Who are the top 3 customers by total spending?
-- Concepts used: JOIN, GROUP BY, ORDER BY, LIMIT
-- ────────────────────────────────────────────────────────────
SELECT
    c.customer_name,
    SUM(oi.quantity * p.price) AS total_spent
FROM order_items oi
JOIN orders o     ON oi.order_id = o.order_id
JOIN customers c  ON o.customer_id = c.customer_id
JOIN products p   ON oi.product_id = p.product_id
GROUP BY c.customer_name
ORDER BY total_spent DESC
LIMIT 3;


-- ────────────────────────────────────────────────────────────
-- Q4: Which product category generates the most revenue?
-- Concepts used: JOIN, GROUP BY, aggregate function
-- ────────────────────────────────────────────────────────────
SELECT
    p.category,
    SUM(oi.quantity * p.price) AS revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY revenue DESC;


-- ────────────────────────────────────────────────────────────
-- Q5: What are the top 5 best-selling products by quantity?
-- Concepts used: JOIN, GROUP BY, ORDER BY, LIMIT
-- ────────────────────────────────────────────────────────────
SELECT
    p.product_name,
    SUM(oi.quantity) AS total_units_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_units_sold DESC
LIMIT 5;


-- ────────────────────────────────────────────────────────────
-- Q6: Which customers placed more than 1 order?
-- Concepts used: GROUP BY, HAVING (filtering on aggregate results)
-- ────────────────────────────────────────────────────────────
SELECT
    c.customer_name,
    COUNT(o.order_id) AS number_of_orders
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_name
HAVING COUNT(o.order_id) > 1
ORDER BY number_of_orders DESC;


-- ────────────────────────────────────────────────────────────
-- Q7: What is the average order value?
-- Concepts used: Subquery, aggregate functions
-- ────────────────────────────────────────────────────────────
SELECT
    AVG(order_total) AS average_order_value
FROM (
    SELECT
        o.order_id,
        SUM(oi.quantity * p.price) AS order_total
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p     ON oi.product_id = p.product_id
    GROUP BY o.order_id
) AS order_totals;


-- ────────────────────────────────────────────────────────────
-- Q8: How many orders were placed each month?
-- Concepts used: Date functions (MONTH, YEAR), GROUP BY
-- ────────────────────────────────────────────────────────────
SELECT
    YEAR(order_date)  AS order_year,
    MONTH(order_date) AS order_month,
    COUNT(order_id)   AS total_orders
FROM orders
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY order_year, order_month;


-- ────────────────────────────────────────────────────────────
-- Q9: Which customers have NEVER placed an order?
-- Concepts used: LEFT JOIN, IS NULL (finding unmatched rows)
-- ────────────────────────────────────────────────────────────
SELECT
    c.customer_name
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;


-- ────────────────────────────────────────────────────────────
-- Q10: What is the most expensive product in each category?
-- Concepts used: Window function (RANK) — intermediate/advanced SQL
-- ────────────────────────────────────────────────────────────
SELECT category, product_name, price
FROM (
    SELECT
        category,
        product_name,
        price,
        RANK() OVER (PARTITION BY category ORDER BY price DESC) AS price_rank
    FROM products
) ranked
WHERE price_rank = 1;
