DROP DATABASE IF EXISTS course_platform_db;
CREATE DATABASE course_platform_db;
USE course_platform_db;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100)
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

CREATE TABLE grades (
    grade_id INT PRIMARY KEY,
    enrollment_id INT,
    score INT,
    FOREIGN KEY (enrollment_id) REFERENCES enrollments(enrollment_id)
);

INSERT INTO students VALUES 
(1, 'Alice'),
(2, 'Bob'),
(3, 'Charlie'),
(4, 'Diana');

INSERT INTO courses VALUES 
(1, 'SQL'),
(2, 'Python'),
(3, 'Java');

INSERT INTO enrollments VALUES 
(1, 1, 1),
(2, 2, 1),
(3, 3, 2),
(4, 4, 3),
(5, 1, 2),
(6, 2, 2);

INSERT INTO grades VALUES 
(1, 1, 85),
(2, 2, 78),
(3, 3, 92),
(4, 4, 65),
(5, 5, 88),
(6, 6, 73);

SELECT * FROM students
WHERE student_id IN (
    SELECT student_id FROM enrollments
    WHERE course_id IN (
        SELECT course_id FROM courses WHERE course_name = 'Python'
    )
);

SELECT s.name, c.course_name, g.score
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN courses c ON e.course_id = c.course_id
INNER JOIN grades g ON e.enrollment_id = g.enrollment_id;

SELECT s.name, c.course_name, g.score,
  CASE
    WHEN g.score >= 85 THEN 'A'
    WHEN g.score >= 70 THEN 'B'
    WHEN g.score >= 50 THEN 'C'
    ELSE 'F'
  END AS grade
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
JOIN grades g ON e.enrollment_id = g.enrollment_id;

SELECT c.course_name, AVG(g.score) AS avg_score
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
JOIN grades g ON e.enrollment_id = g.enrollment_id
GROUP BY c.course_name;

SELECT c.course_name, COUNT(e.enrollment_id) AS student_count
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_name
HAVING COUNT(e.enrollment_id) > 50;

SELECT * FROM students
WHERE student_id IN (
    SELECT student_id FROM enrollments
    WHERE course_id IN (1, 2)
);

SELECT s.name, c.course_name, g.score
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN grades g ON e.enrollment_id = g.enrollment_id
JOIN courses c ON e.course_id = c.course_id
WHERE g.score = (
    SELECT MAX(g2.score)
    FROM enrollments e2
    JOIN grades g2 ON e2.enrollment_id = g2.enrollment_id
    WHERE e2.course_id = e.course_id
);
