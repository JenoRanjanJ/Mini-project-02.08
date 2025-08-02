DROP DATABASE IF EXISTS bookstore_db;
CREATE DATABASE bookstore_db;
USE bookstore_db;

-- Create tables
CREATE TABLE authors (
    author_id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE books (
    book_id INT PRIMARY KEY,
    title VARCHAR(100),
    author_id INT,
    genre VARCHAR(50),
    price DECIMAL(10,2),
    format VARCHAR(10), -- 'Physical' or 'eBook'
    FOREIGN KEY (author_id) REFERENCES authors(author_id)
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    book_id INT,
    customer_id INT,
    quantity INT,
    order_date DATE,
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Sample data
INSERT INTO authors VALUES
(1, 'George Orwell'),
(2, 'J.K. Rowling'),
(3, 'Haruki Murakami');

INSERT INTO books VALUES
(1, '1984', 1, 'Dystopian', 300, 'Physical'),
(2, 'Animal Farm', 1, 'Political Satire', 250, 'eBook'),
(3, 'Harry Potter', 2, 'Fantasy', 500, 'Physical'),
(4, 'Kafka on the Shore', 3, 'Magical Realism', 450, 'Physical'),
(5, 'Norwegian Wood', 3, 'Romance', 400, 'eBook');

INSERT INTO customers VALUES
(1, 'Alice', 'alice@example.com'),
(2, 'Bob', 'bob@example.com');

INSERT INTO orders VALUES
(1, 1, 1, 2, '2025-07-01'),
(2, 3, 2, 1, '2025-07-10'),
(3, 4, 1, 3, '2025-07-15'),
(4, 2, 2, 1, '2025-08-01');

-- SELECT books, filter by genre
SELECT * FROM books
WHERE genre = 'Fantasy';

-- JOIN books with authors and sales
SELECT b.title, a.name AS author_name, SUM(o.quantity) AS total_sold
FROM books b
JOIN authors a ON b.author_id = a.author_id
JOIN orders o ON b.book_id = o.book_id
GROUP BY b.title, a.name;

-- Total and average sales per author
SELECT a.name, SUM(o.quantity * b.price) AS total_revenue, AVG(o.quantity * b.price) AS avg_sale
FROM authors a
JOIN books b ON a.author_id = b.author_id
JOIN orders o ON b.book_id = o.book_id
GROUP BY a.name;

-- Filter duplicate books
SELECT DISTINCT title FROM books;

-- Orders between two dates
SELECT * FROM orders
WHERE order_date BETWEEN '2025-07-01' AND '2025-07-31';

-- Books never sold
SELECT * FROM books
WHERE book_id NOT IN (SELECT DISTINCT book_id FROM orders);

-- CASE WHEN to classify sales performance
SELECT b.title, SUM(o.quantity * b.price) AS total_revenue,
  CASE
    WHEN SUM(o.quantity * b.price) >= 1000 THEN 'High'
    WHEN SUM(o.quantity * b.price) >= 500 THEN 'Medium'
    ELSE 'Low'
  END AS performance
FROM books b
JOIN orders o ON b.book_id = o.book_id
GROUP BY b.title;

-- Sort books by revenue and author name
SELECT b.title, a.name AS author_name, SUM(o.quantity * b.price) AS revenue
FROM books b
JOIN authors a ON b.author_id = a.author_id
JOIN orders o ON b.book_id = o.book_id
GROUP BY b.title, a.name
ORDER BY revenue DESC, author_name ASC;

-- UNION: merge physical and eBook sales
SELECT b.title, 'Physical' AS format, SUM(o.quantity) AS total_sold
FROM books b
JOIN orders o ON b.book_id = o.book_id
WHERE b.format = 'Physical'
GROUP BY b.title

UNION

SELECT b.title, 'eBook' AS format, SUM(o.quantity) AS total_sold
FROM books b
JOIN orders o ON b.book_id = o.book_id
WHERE b.format = 'eBook'
GROUP BY b.title;
