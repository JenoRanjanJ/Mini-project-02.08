SHOW DATABASES;
DROP DATABASE IF EXISTS movie_rental_db;
CREATE DATABASE movie_rental_db;
USE movie_rental_db;

CREATE TABLE genres (
    genre_id INT PRIMARY KEY,
    genre_name VARCHAR(50)
);

CREATE TABLE movies (
    movie_id INT PRIMARY KEY,
    title VARCHAR(100),
    genre_id INT,
    price DECIMAL(8,2),
    FOREIGN KEY (genre_id) REFERENCES genres(genre_id)
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE rentals (
    rental_id INT PRIMARY KEY,
    movie_id INT,
    customer_id INT,
    rental_date DATE,
    return_date DATE,
    due_date DATE,
    revenue DECIMAL(8,2),
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE purchases (
    purchase_id INT PRIMARY KEY,
    customer_id INT,
    movie_id INT,
    purchase_date DATE,
    amount DECIMAL(8,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id)
);

INSERT INTO genres VALUES
(1, 'Action'), (2, 'Comedy'), (3, 'Drama');

INSERT INTO movies VALUES
(1, 'Fast & Furious', 1, 150),
(2, 'Die Hard', 1, 120),
(3, 'The Hangover', 2, 100),
(4, 'Superbad', 2, 90),
(5, 'The Shawshank Redemption', 3, 200),
(6, 'Forrest Gump', 3, 180);

INSERT INTO customers VALUES
(1, 'Alice', 'alice@example.com'),
(2, 'Bob', 'bob@example.com');

INSERT INTO rentals VALUES
(1, 1, 1, '2025-07-01', '2025-07-05', '2025-07-03', 150),
(2, 1, 2, '2025-07-02', '2025-07-04', '2025-07-03', 150),
(3, 2, 1, '2025-07-03', '2025-07-08', '2025-07-06', 120),
(4, 3, 2, '2025-07-04', NULL, '2025-07-06', 100),
(5, 4, 1, '2025-07-05', '2025-07-06', '2025-07-06', 90),
(6, 5, 2, '2025-07-06', '2025-07-10', '2025-07-07', 200),
(7, 6, 1, '2025-07-07', NULL, '2025-07-10', 180);

INSERT INTO purchases VALUES
(1, 1, 2, '2025-07-15', 120),
(2, 2, 3, '2025-07-16', 100);

SELECT * FROM (
    SELECT g.genre_name, m.title, COUNT(*) AS total_rentals,
           RANK() OVER (PARTITION BY g.genre_name ORDER BY COUNT(*) DESC) AS rnk
    FROM rentals r
    JOIN movies m ON r.movie_id = m.movie_id
    JOIN genres g ON m.genre_id = g.genre_id
    GROUP BY g.genre_name, m.title
) AS ranked
WHERE rnk <= 3;

SELECT * FROM movies
WHERE title LIKE '%Fast%';

SELECT g.genre_name, SUM(r.revenue) AS total_revenue
FROM rentals r
JOIN movies m ON r.movie_id = m.movie_id
JOIN genres g ON m.genre_id = g.genre_id
GROUP BY g.genre_name;

SELECT c.name, m.title, r.rental_date
FROM rentals r
JOIN customers c ON r.customer_id = c.customer_id
JOIN movies m ON r.movie_id = m.movie_id
WHERE r.return_date IS NULL;

SELECT r.rental_id, c.name, m.title, r.due_date, r.return_date,
  CASE
    WHEN r.return_date IS NULL THEN 'Not Returned'
    WHEN r.return_date > r.due_date THEN 'Late'
    ELSE 'On Time'
  END AS return_status
FROM rentals r
JOIN customers c ON r.customer_id = c.customer_id
JOIN movies m ON r.movie_id = m.movie_id;

SELECT c.name, m.title, r.rental_date AS activity_date, r.revenue AS amount, 'Rental' AS type
FROM rentals r
JOIN customers c ON r.customer_id = c.customer_id
JOIN movies m ON r.movie_id = m.movie_id

UNION ALL

SELECT c.name, m.title, p.purchase_date, p.amount, 'Purchase'
FROM purchases p
JOIN customers c ON p.customer_id = c.customer_id
JOIN movies m ON p.movie_id = m.movie_id;

SELECT c.name, c.email, m.title, r.rental_date, r.return_date
FROM rentals r
JOIN customers c ON r.customer_id = c.customer_id
JOIN movies m ON r.movie_id = m.movie_id;
