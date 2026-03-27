-- Create database
CREATE DATABASE IF NOT EXISTS inventory_db;

USE inventory_db;

-- Create products table
CREATE TABLE IF NOT EXISTS products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    quantity INT,
    price DECIMAL(10,2),
    expiry_date DATE,
    reorder_level INT,
    supplier VARCHAR(100)
);

-- Sample data
INSERT INTO products (product_name, category, quantity, price, expiry_date, reorder_level, supplier)
VALUES
('Milk', 'Dairy', 50, 80.00, '2026-04-01', 20, 'FreshFoods Inc.'),
('Bread', 'Bakery', 30, 50.00, '2026-03-29', 15, 'BakeHouse'),
('Canned Tuna', 'Canned Goods', 100, 120.00, '2027-01-01', 50, 'OceanFoods'),
('Eggs', 'Dairy', 60, 10.00, '2026-03-28', 30, 'Happy Farms'),
('Juice', 'Beverages', 25, 60.00, '2026-04-05', 20, 'FreshFoods Inc.');