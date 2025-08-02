DROP DATABASE IF EXISTS gadget_store_db;
CREATE DATABASE gadget_store_db;
USE gadget_store_db;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    location VARCHAR(100),
    join_date DATE
);

CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    name VARCHAR(100),
    category_id INT,
    price DECIMAL(10,2),
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    order_date DATE,
    quantity INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers VALUES
(1, 'Alice', 'Delhi', '2025-01-01'),
(2, 'Bob', 'Mumbai', '2025-02-15'),
(3, 'Charlie', 'Delhi', '2025-03-10');

INSERT INTO categories VALUES
(1, 'Smartphones'),
(2, 'Accessories'),
(3, 'Laptops');

INSERT INTO products VALUES
(1, 'iPhone 15', 1, 1200.00),
(2, 'Charger', 2, 30.00),
(3, 'MacBook Air', 3, 1400.00),
(4, 'Phone Case', 2, 20.00);

INSERT INTO orders VALUES
(1, 1, 1, '2025-06-01', 1),
(2, 2, 3, '2025-06-02', 1),
(3, 1, 2, '2025-06-03', 2),
(4, 3, 1, '2025-06-05', 1),
(5, 2, 4, '2025-06-06', 1);

SELECT DISTINCT location FROM customers;

SELECT * FROM orders
WHERE quantity * (SELECT price FROM products WHERE products.product_id = orders.product_id) BETWEEN 1000 AND 2000;

SELECT * FROM customers
WHERE customer_id NOT IN (
    SELECT customer_id
    FROM orders
    JOIN products ON orders.product_id = products.product_id
    JOIN categories ON products.category_id = categories.category_id
    WHERE categories.category_name = 'Accessories'
);

SELECT
  MAX(p.price * o.quantity) AS max_order_value,
  MIN(p.price * o.quantity) AS min_order_value
FROM orders o
JOIN products p ON o.product_id = p.product_id;

SELECT p.name AS product_name, c.category_name
FROM products p
JOIN categories c ON p.category_id = c.category_id;

SELECT p.name, COUNT(*) AS total_orders
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.name
ORDER BY total_orders DESC;

SELECT name,
  CASE
    WHEN customer_id IN (
        SELECT customer_id
        FROM orders
        GROUP BY customer_id
        HAVING COUNT(*) > 2
    ) THEN 'VIP'
    ELSE 'Regular'
  END AS customer_type
FROM customers;
