CREATE DATABASE IF NOT EXISTS revenue_analysis;
USE revenue_analysis;

CREATE TABLE customers (
    customer_id VARCHAR(10) PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL
);

CREATE TABLE orders (
    order_id VARCHAR(10) PRIMARY KEY,
    order_date DATE NOT NULL,
    customer_id VARCHAR(10),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_id VARCHAR(10),
    customer_id VARCHAR(10),
    product_name VARCHAR(100),
    quantity INT,
    price DECIMAL(12,2),
    PRIMARY KEY (order_id, product_name),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO customers (customer_id, customer_name)
VALUES
('KH01', 'Nguyễn Văn An'),
('KH02', 'Trần Thị Bình'),
('KH03', 'Lê Hoàng Cường');

INSERT INTO orders (order_id, order_date, customer_id)
VALUES
('DH01', '2024-10-01', 'KH01'),
('DH02', '2024-10-03', 'KH02'),
('DH03', '2024-10-05', 'KH01'),
('DH04', '2024-10-07', 'KH03'),
('DH05', '2024-10-09', 'KH02');

INSERT INTO order_items (order_id, customer_id, product_name, quantity, price)
VALUES
('DH01', 'KH01', 'Laptop Dell', 1, 14000000),
('DH01', 'KH01', 'Chuột Logitech', 2, 350000),
('DH02', 'KH02', 'Tai nghe Sony', 1, 7000000),
('DH02', 'KH02', 'Bàn phím cơ', 1, 1500000),
('DH03', 'KH01', 'iPhone 15', 1, 20000000),
('DH04', 'KH03', 'Ốp lưng', 3, 150000),
('DH04', 'KH03', 'Sạc dự phòng', 1, 600000),
('DH05', 'KH02', 'Màn hình LG', 2, 6000000),
('DH05', 'KH02', 'Loa Bluetooth', 1, 3000000);

SELECT o.order_id, c.customer_name, SUM(oi.quantity * oi.price) AS total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, c.customer_name;

SELECT c.customer_id, c.customer_name, SUM(oi.quantity * oi.price) AS total_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.customer_name;

SELECT c.customer_id, c.customer_name, SUM(oi.quantity * oi.price) AS total_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(oi.quantity * oi.price) > 20000000;

SELECT c.customer_id, c.customer_name, SUM(oi.quantity * oi.price) AS total_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(oi.quantity * oi.price) = (
    SELECT MAX(revenue)
    FROM (
        SELECT SUM(oi2.quantity * oi2.price) AS revenue
        FROM orders o2
        JOIN order_items oi2 ON o2.order_id = oi2.order_id
        GROUP BY o2.customer_id
    ) AS t
);