DROP DATABASE IF EXISTS restaurant_db;
CREATE DATABASE restaurant_db;
USE restaurant_db;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    join_date DATE
);

CREATE TABLE staff (
    staff_id INT PRIMARY KEY,
    name VARCHAR(100),
    role VARCHAR(50)
);

CREATE TABLE menu_items (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(100),
    price DECIMAL(8,2)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    staff_id INT,
    item_id INT,
    order_date DATE,
    order_type VARCHAR(20),
    quantity INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (staff_id) REFERENCES staff(staff_id),
    FOREIGN KEY (item_id) REFERENCES menu_items(item_id)
);

INSERT INTO customers VALUES
(1, 'Alice', '2025-01-01'),
(2, 'Bob', '2025-02-01'),
(3, 'Charlie', '2025-03-01');

INSERT INTO staff VALUES
(1, 'John', 'Waiter'),
(2, 'Sara', 'Waiter');

INSERT INTO menu_items VALUES
(1, 'Margherita Pizza', 8.50),
(2, 'Veggie Pizza', 9.00),
(3, 'Burger', 6.50),
(4, 'Pasta', 7.00);

INSERT INTO orders VALUES
(1, 1, 1, 1, '2025-07-01', 'Dine-In', 2),
(2, 2, 1, 2, '2025-07-01', 'Delivery', 1),
(3, 3, 2, 3, '2025-07-02', 'Dine-In', 1),
(4, 1, 2, 4, '2025-07-03', 'Dine-In', 1),
(5, 1, 1, 1, '2025-07-04', 'Delivery', 1),
(6, 1, 2, 2, '2025-07-05', 'Delivery', 1);

SELECT o.order_id, c.name AS customer, s.name AS staff, m.item_name, o.order_date, o.order_type
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN staff s ON o.staff_id = s.staff_id
INNER JOIN menu_items m ON o.item_id = m.item_id;

SELECT * FROM menu_items WHERE item_name LIKE '%Pizza%';

SELECT s.name, COUNT(*) AS total_orders
FROM orders o
JOIN staff s ON o.staff_id = s.staff_id
GROUP BY s.name;

SELECT c.name, (m.price * o.quantity) AS amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN menu_items m ON o.item_id = m.item_id
ORDER BY amount DESC, c.name;

SELECT name,
  CASE
    WHEN customer_id IN (
      SELECT customer_id
      FROM orders
      GROUP BY customer_id
      HAVING COUNT(*) > 1
    ) THEN 'Returning'
    ELSE 'New'
  END AS customer_type
FROM customers;

SELECT * FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
    GROUP BY customer_id
    HAVING COUNT(*) > 5
);

SELECT * FROM orders WHERE order_type = 'Dine-In'
UNION
SELECT * FROM orders WHERE order_type = 'Delivery';
