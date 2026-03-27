DROP DATABASE IF EXISTS inventory_db;
CREATE DATABASE inventory_db;
USE inventory_db;

CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE suppliers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    category_id INT,
    supplier_id INT,
    quantity INT,
    price DOUBLE,
    spoilage_rate DOUBLE,
    FOREIGN KEY (category_id) REFERENCES categories(id),
    FOREIGN KEY (supplier_id) REFERENCES suppliers(id)
);

INSERT INTO categories (name) VALUES
('Fruits'), ('Dairy'), ('Beverages'), ('Snacks'), ('Vegetables');

INSERT INTO suppliers (name) VALUES
('Supplier A'), ('Supplier B'), ('Supplier C'), ('Supplier D'), ('Supplier E');

INSERT INTO products (name, category_id, supplier_id, quantity, price, spoilage_rate) VALUES
('Apple', 1, 1, 100, 10, 0.1),
('Milk', 2, 2, 50, 60, 0.3),
('Cola', 3, 3, 200, 25, 0.05),
('Chips', 4, 4, 80, 20, 0.02),
('Carrot', 5, 5, 40, 15, 0.15);