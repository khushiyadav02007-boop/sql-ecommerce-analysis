-- ============================================================
-- sample_data.sql
-- Inserts realistic sample data into all tables.
-- Run schema.sql FIRST, then this file.
-- ============================================================

USE ecommerce_analysis;

-- ── Customers (10 customers, multiple countries) ──────────────
INSERT INTO customers VALUES
(1,  'Aarav Sharma',   'India', '2024-01-10'),
(2,  'Priya Mehta',    'India', '2024-02-15'),
(3,  'John Smith',     'USA',   '2024-01-20'),
(4,  'Sara Johnson',   'UK',    '2024-03-05'),
(5,  'Wei Chen',       'China', '2024-02-28'),
(6,  'Maria Garcia',   'Spain', '2024-04-01'),
(7,  'Rahul Verma',    'India', '2024-01-25'),
(8,  'Emma Wilson',    'UK',    '2024-03-18'),
(9,  'Liu Yang',       'China', '2024-04-10'),
(10, 'David Brown',    'USA',   '2024-02-05');

-- ── Products (10 products across categories) ──────────────────
INSERT INTO products VALUES
(101, 'Laptop',          'Electronics', 55000.00),
(102, 'Wireless Mouse',  'Electronics', 500.00),
(103, 'Mechanical Keyboard', 'Electronics', 1500.00),
(104, 'Monitor 24-inch', 'Electronics', 12000.00),
(105, 'Headphones',      'Electronics', 2000.00),
(106, 'Office Chair',    'Furniture',   8000.00),
(107, 'Desk Lamp',       'Furniture',   1200.00),
(108, 'Notebook Set',    'Stationery',  300.00),
(109, 'Backpack',        'Accessories', 1800.00),
(110, 'Water Bottle',    'Accessories', 450.00);

-- ── Orders (15 orders across customers and dates) ──────────────
INSERT INTO orders VALUES
(1001, 1,  '2024-05-01'),
(1002, 2,  '2024-05-02'),
(1003, 3,  '2024-05-03'),
(1004, 1,  '2024-05-10'),
(1005, 4,  '2024-05-12'),
(1006, 5,  '2024-05-14'),
(1007, 2,  '2024-05-15'),
(1008, 6,  '2024-05-18'),
(1009, 7,  '2024-05-20'),
(1010, 3,  '2024-05-22'),
(1011, 8,  '2024-06-01'),
(1012, 9,  '2024-06-03'),
(1013, 1,  '2024-06-05'),
(1014, 10, '2024-06-08'),
(1015, 4,  '2024-06-10');

-- ── Order Items (links each order to one or more products) ─────
INSERT INTO order_items VALUES
(1,  1001, 101, 1),  -- Aarav bought 1 Laptop
(2,  1001, 102, 2),  -- and 2 Mice
(3,  1002, 105, 1),  -- Priya bought 1 Headphones
(4,  1003, 103, 1),  -- John bought 1 Keyboard
(5,  1004, 104, 1),  -- Aarav bought 1 Monitor
(6,  1004, 102, 1),  -- and 1 Mouse
(7,  1005, 101, 1),  -- Sara bought 1 Laptop
(8,  1006, 109, 2),  -- Wei bought 2 Backpacks
(9,  1007, 108, 5),  -- Priya bought 5 Notebook Sets
(10, 1008, 106, 1),  -- Maria bought 1 Office Chair
(11, 1009, 107, 1),  -- Rahul bought 1 Desk Lamp
(12, 1010, 105, 2),  -- John bought 2 Headphones
(13, 1011, 110, 3),  -- Emma bought 3 Water Bottles
(14, 1012, 101, 1),  -- Liu bought 1 Laptop
(15, 1013, 103, 1),  -- Aarav bought 1 Keyboard
(16, 1013, 102, 1),  -- and 1 Mouse
(17, 1014, 104, 1),  -- David bought 1 Monitor
(18, 1015, 109, 1);  -- Sara bought 1 Backpack

USE ecommerce_analysis;
SELECT * FROM customers;

SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;