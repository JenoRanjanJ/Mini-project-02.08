DROP DATABASE IF EXISTS university_db;
CREATE DATABASE university_db;
USE university_db;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100)
);

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_code VARCHAR(10),
    course_name VARCHAR(100),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    grade INT,
    dropped BOOLEAN,
    completed BOOLEAN,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

INSERT INTO departments VALUES
(1, 'Computer Science'),
(2, 'Mathematics');

INSERT INTO students VALUES
(1, 'Alice', 1),
(2, 'Bob', 1),
(3, 'Charlie', 2),
(4, 'Daisy', 2);

INSERT INTO courses VALUES
(1, 'CS101', 'Python Programming', 1),
(2, 'CS102', 'SQL Fundamentals', 1),
(3, 'MA101', 'Calculus', 2);

INSERT INTO enrollments VALUES
(1, 1, 1, 85, FALSE, TRUE),
(2, 2, 1, 45, FALSE, TRUE),
(3, 2, 2, 70, FALSE, TRUE),
(4, 3, 3, 50, TRUE, FALSE),
(5, 1, 2, 90, FALSE, TRUE);

SELECT course_id, COUNT(*) AS enrollment_count
FROM enrollments
GROUP BY course_id;

SELECT course_id, dropout_count
FROM (
    SELECT course_id, COUNT(*) AS dropout_count
    FROM enrollments
    WHERE dropped = TRUE
    GROUP BY course_id
) AS sub
ORDER BY dropout_count DESC
LIMIT 1;

SELECT s.student_id, s.student_name
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;

SELECT student_id, course_id,
    CASE
        WHEN grade >= 50 THEN 'Pass'
        ELSE 'Fail'
    END AS result
FROM enrollments;

SELECT * FROM courses
WHERE course_code IN ('CS101', 'CS102');

SELECT student_id FROM enrollments
WHERE course_id = (SELECT course_id FROM courses WHERE course_code = 'CS101')
AND completed = TRUE
INTERSECT
SELECT student_id FROM enrollments
WHERE course_id = (SELECT course_id FROM courses WHERE course_code = 'CS102')
AND completed = TRUE;
