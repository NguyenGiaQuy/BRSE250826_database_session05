CREATE DATABASE IF NOT EXISTS subquery_practice;
USE subquery_practice;

CREATE TABLE products (
    product_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(12,2)
);

INSERT INTO products (product_id, product_name, category, price)
VALUES
('SP01', 'Dell Inspiron 15', 'Laptop', 14000000),
('SP02', 'MacBook Air M2', 'Laptop', 24000000),
('SP03', 'Asus Vivobook 14', 'Laptop', 12500000),
('SP04', 'iPhone 15', 'Phone', 20000000),
('SP05', 'Samsung Galaxy A55', 'Phone', 9000000),
('SP06', 'Samsung Galaxy S24', 'Phone', 22000000),
('SP07', 'iPad Gen 10', 'Tablet', 8000000),
('SP08', 'Xiaomi Pad 6', 'Tablet', 7500000),
('SP09', 'Logitech M331', 'Accessory', 350000),
('SP10', 'Sony WH-1000XM5', 'Accessory', 7000000);

SELECT * FROM products
WHERE price > (SELECT AVG(price) FROM products);

SELECT * FROM products p
WHERE price = (
    SELECT MAX(price) FROM products
    WHERE category = p.category
);

SELECT * FROM products
WHERE category IN (
    SELECT category FROM products
    WHERE price > 20000000
);