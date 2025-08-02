DROP DATABASE IF EXISTS employee_review_db;
CREATE DATABASE employee_review_db;
USE employee_review_db;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    name VARCHAR(100),
    manager_id INT,
    department_id INT,
    FOREIGN KEY (manager_id) REFERENCES employees(employee_id),
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE reviews (
    review_id INT PRIMARY KEY,
    employee_id INT,
    review_date DATE,
    score INT,
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

INSERT INTO departments VALUES
(1, 'HR'),
(2, 'Engineering'),
(3, 'Sales');

INSERT INTO employees VALUES
(1, 'Alice', NULL, 1),
(2, 'Bob', 1, 2),
(3, 'Charlie', 1, 2),
(4, 'Diana', 2, 2),
(5, 'Eve', 3, 3);

INSERT INTO reviews VALUES
(1, 2, '2025-01-10', 85),
(2, 3, '2025-02-15', 78),
(3, 4, '2025-03-05', 92),
(4, 5, '2025-01-20', 60),
(5, 2, '2025-06-01', 88);

SELECT e1.name AS employee, e2.name AS manager
FROM employees e1
LEFT JOIN employees e2 ON e1.manager_id = e2.employee_id;

SELECT r.review_id, r.employee_id, r.review_date, r.score,
       ROW_NUMBER() OVER (PARTITION BY r.employee_id ORDER BY r.review_date DESC) AS rn
FROM reviews r;

SELECT d.department_name, AVG(r.score) AS avg_score
FROM reviews r
JOIN employees e ON r.employee_id = e.employee_id
JOIN departments d ON e.department_id = d.department_id
GROUP BY d.department_name;

SELECT r.employee_id, r.score,
  CASE
    WHEN r.score >= 85 THEN 'Excellent'
    WHEN r.score >= 70 THEN 'Good'
    WHEN r.score >= 50 THEN 'Average'
    ELSE 'Poor'
  END AS rating
FROM reviews r;

SELECT * FROM reviews
WHERE score IS NOT NULL;

SELECT e.name, (
    SELECT r2.review_date
    FROM reviews r2
    WHERE r2.employee_id = e.employee_id
    ORDER BY r2.review_date DESC
    LIMIT 1
) AS latest_review_date
FROM employees e;

SELECT e.name, d.department_name, r.score
FROM employees e
JOIN departments d ON e.department_id = d.department_id
JOIN reviews r ON e.employee_id = r.employee_id
ORDER BY r.score DESC, d.department_name;
