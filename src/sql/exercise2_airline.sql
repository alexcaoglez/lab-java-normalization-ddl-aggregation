-- =====================================================
-- Exercise 3: Normalize an Online Bookstore Database
-- =====================================================

-- Step 1: Raw Dataset Analysis
-- Customer Name | Customer Status | Order ID | Book Title | Total Book Units | Order Total Cost | Total Customer Miles

-- Step 2: Functional Dependencies Analysis
-- customer_id -> customer_name, customer_status, total_customer_miles
-- book_id -> book_title, total_units_sold
-- order_id -> customer_id, book_id, order_total_cost
-- customer_id -> total_customer_miles

-- Step 3: DDL - Normalized Schema (3NF)

-- Drop tables if exist
DROP TABLE IF EXISTS customer_orders;
DROP TABLE IF EXISTS books;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS order_miles;

-- Create books table
CREATE TABLE books (
    book_id INT PRIMARY KEY,
    book_title VARCHAR(100) NOT NULL,
    total_units_sold INT NOT NULL DEFAULT 0
);

-- Create orders table
CREATE TABLE orders (
    order_id VARCHAR(20) PRIMARY KEY,
    customer_id INT NOT NULL,
    book_id INT NOT NULL,
    order_total_cost DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (book_id) REFERENCES books(book_id)
);

-- Create customers table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    status VARCHAR(20) NOT NULL CHECK (status IN ('None', 'Silver', 'Gold')),
    total_customer_miles INT NOT NULL
);

-- Create order_miles table
CREATE TABLE order_miles (
    order_id VARCHAR(20),
    order_miles INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

-- Step 4: Insert sample data

-- Insert books
INSERT INTO books (book_id, book_title, total_units_sold) VALUES
(1, 'To Kill a Mockingbird', 100000),
(2, 'Pride and Prejudice', 50000),
(3, '1984', 75000);

-- Insert customers
INSERT INTO customers (customer_id, customer_name, status, total_customer_miles) VALUES
(1, 'Agustine Riviera', 'Silver', 115235),
(2, 'Alaina Sepulvida', 'None', 6008),
(3, 'Tom Jones', 'Gold', 205767),
(4, 'Sam Rio', 'None', 2653),
(5, 'Jessica James', 'Silver', 127656),
(6, 'Ana Janco', 'Silver', 136773),
(7, 'Jennifer Cortez', 'Gold', 300582),
(8, 'Christian Janco', 'Silver', 14642);

-- Insert orders
INSERT INTO orders (order_id, customer_id, book_id, order_total_cost) VALUES
('OFTOPUR1', 1, 2, 1000),
('OFTOPUR2', 2, 3, 200),
('OFTOPUR3', 3, 2, 1200),
('OFTOPUR4', 2, 2, 250);

-- Insert order_miles
INSERT INTO order_miles (order_id, order_miles) VALUES
('OFTOPUR1', 50),
('OFTOPUR2', 75),
('OFTOPUR3', 35),
('OFTOPUR4', 20);

-- Verify the data
SELECT * FROM books;
SELECT * FROM orders;
SELECT * FROM customers;
SELECT * FROM order_miles;

-- Show normalized relationships
SELECT c.customer_name, c.status, o.order_id, b.book_title, o.order_total_cost, m.order_miles
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN books b ON o.book_id = b.book_id
JOIN order_miles m ON o.order_id = m.order_id;
