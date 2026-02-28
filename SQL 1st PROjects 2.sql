CREATE DATABASE ecommerce_project;
USE ecommerce_project;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50),
    signup_date DATE
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock INT
);
CREATE TABLE order_items (
    item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10,2),

    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
INSERT INTO customers (name, email, city, signup_date) VALUES
('Rahul Sharma','rahul@gmail.com','Delhi','2024-01-10'),
('Priya Singh','priya@gmail.com','Mumbai','2024-02-05'),
('Amit Verma','amit@gmail.com','Jaipur','2024-03-12');
INSERT INTO products (product_name, category, price, stock) VALUES
('Laptop','Electronics',55000,10),
('Phone','Electronics',20000,15),
('Shoes','Fashion',3000,25),
('Watch','Accessories',2500,30);
INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1,'2024-04-01',75000),
(2,'2024-04-03',3000),
(1,'2024-04-05',20000)
SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT SUM(total_amount) AS total_sales FROM orders;
SELECT customer_id, SUM(total_amount) AS total_spent
FROM orders
GROUP BY customer_id;
SELECT category, COUNT(*) AS total_products
FROM products
GROUP BY category
ORDER BY total_products DESC;
SELECT c.name, SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name;
SELECT c.name, SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name
ORDER BY total_spent DESC
LIMIT 1;
SELECT c.name, COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name
ORDER BY total_orders DESC;
SELECT SUM(total_amount) AS total_revenue
FROM orders;
SELECT AVG(total_amount) AS avg_order_value
FROM orders;
SELECT p.category, SUM(oi.quantity * oi.price) AS revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.category;
SELECT p.product_name, SUM(oi.quantity) AS total_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC
LIMIT 1;
INSERT INTO order_items (order_id, product_id, quantity, price)
VALUES
(1, 1, 1, 55000),
(1, 3, 2, 3000),
(2, 2, 1, 20000),
(3, 4, 3, 2500);
SELECT p.product_name, SUM(oi.quantity) AS total_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC
LIMIT 1;
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month,
       SUM(total_amount) AS revenue
FROM orders
GROUP BY month
ORDER BY month;
SELECT p.product_name, SUM(oi.quantity) AS total_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC
LIMIT 3;
SELECT name
FROM customers
WHERE customer_id NOT IN (
    SELECT DISTINCT customer_id FROM orders
);
SELECT *
FROM orders
ORDER BY total_amount DESC
LIMIT 1;
SELECT c.name, SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name
ORDER BY total_spent DESC;
SHOW DATABASES;
USE ecommerce_project;
SHOW TABLES;
SELECT * FROM customers;
