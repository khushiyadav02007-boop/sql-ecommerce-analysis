# E-Commerce Sales Analysis (SQL)

A SQL project analyzing an e-commerce database to answer real business questions — covering customer behavior, revenue, product performance, and order trends.

## Project Overview
This project simulates a small e-commerce business with customers, products, orders, and order items. It uses SQL to answer 10 business questions a real analyst would be asked, ranging from basic aggregation to window functions.

## Database Schema
4 related tables:
- **customers** — customer details (name, country, signup date)
- **products** — product catalog (name, category, price)
- **orders** — order records (customer, date)
- **order_items** — line items linking orders to products (many-to-many relationship)

## Tech Stack
MySQL, MySQL Workbench

## Files
```
sql-ecommerce-analysis/
├── schema.sql              # Creates database and tables
├── sample_data.sql         # Inserts sample data
├── analysis_queries.sql    # 10 business questions answered in SQL
└── README.md
```

## How to Run
1. Open MySQL Workbench
2. Run `schema.sql` to create the database and tables
3. Run `sample_data.sql` to populate them with data
4. Run any query from `analysis_queries.sql` to see results

## Business Questions Answered
1. What is the total revenue generated?
2. What is the total revenue per country?
3. Who are the top 3 customers by total spending?
4. Which product category generates the most revenue?
5. What are the top 5 best-selling products by quantity?
6. Which customers placed more than 1 order?
7. What is the average order value?
8. How many orders were placed each month?
9. Which customers have never placed an order?
10. What is the most expensive product in each category? (using window functions)

## SQL Concepts Demonstrated
- Multi-table JOINs (INNER JOIN, LEFT JOIN)
- Aggregate functions (SUM, COUNT, AVG)
- GROUP BY and HAVING
- Subqueries
- Date functions
- Window functions (RANK)

## Built by
Khushi Yadav — [GitHub](https://github.com/khushiyadav02007-boop)
