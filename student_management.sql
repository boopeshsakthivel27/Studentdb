-- Student Management System (MySQL 8.0+)
-- Run this file in MySQL Workbench or the MySQL command-line client.

CREATE DATABASE IF NOT EXISTS student_management;
USE student_management;

DROP VIEW IF EXISTS student_result_summary;
DROP TABLE IF EXISTS marks;
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(80) NOT NULL UNIQUE
);

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    department_id INT NOT NULL,
    admission_year YEAR NOT NULL,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    credits TINYINT NOT NULL CHECK (credits BETWEEN 1 AND 6)
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    semester TINYINT NOT NULL CHECK (semester BETWEEN 1 AND 8),
    UNIQUE (student_id, course_id, semester),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

CREATE TABLE marks (
    mark_id INT PRIMARY KEY AUTO_INCREMENT,
    enrollment_id INT NOT NULL UNIQUE,
    score DECIMAL(5,2) NOT NULL CHECK (score BETWEEN 0 AND 100),
    FOREIGN KEY (enrollment_id) REFERENCES enrollments(enrollment_id)
);

INSERT INTO departments (department_name) VALUES
('Artificial Intelligence and Data Science'),
('Computer Science'),
('Information Technology');

INSERT INTO students (student_name, email, department_id, admission_year) VALUES
('Ananya Kumar', 'ananya@example.com', 1, 2024),
('Rahul S', 'rahul@example.com', 2, 2024),
('Meera Ravi', 'meera@example.com', 1, 2023),
('Arjun K', 'arjun@example.com', 3, 2024),
('Divya M', 'divya@example.com', 2, 2023);

INSERT INTO courses (course_name, credits) VALUES
('Database Management Systems', 4),
('Python Programming', 3),
('Data Structures', 4),
('Web Development', 3);

INSERT INTO enrollments (student_id, course_id, semester) VALUES
(1, 1, 3), (1, 2, 3), (2, 1, 3), (2, 3, 3),
(3, 1, 5), (3, 2, 5), (4, 4, 3), (5, 3, 5);

INSERT INTO marks (enrollment_id, score) VALUES
(1, 88), (2, 92), (3, 76), (4, 81),
(5, 95), (6, 89), (7, 73), (8, 84);

-- 1. Display all students.
SELECT * FROM students;

-- 2. Filter students admitted in 2024.
SELECT student_name, email
FROM students
WHERE admission_year = 2024;

-- 3. Sort students alphabetically.
SELECT student_name
FROM students
ORDER BY student_name ASC;

-- 4. Count students in each department (JOIN + GROUP BY).
SELECT d.department_name, COUNT(s.student_id) AS student_count
FROM departments d
LEFT JOIN students s ON s.department_id = d.department_id
GROUP BY d.department_id, d.department_name
ORDER BY student_count DESC;

-- 5. Show each student's course and score (multiple JOINs).
SELECT s.student_name, c.course_name, e.semester, m.score
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
JOIN courses c ON c.course_id = e.course_id
JOIN marks m ON m.enrollment_id = e.enrollment_id
ORDER BY s.student_name, c.course_name;

-- 6. Calculate average score for each course.
SELECT c.course_name, ROUND(AVG(m.score), 2) AS average_score
FROM courses c
JOIN enrollments e ON e.course_id = c.course_id
JOIN marks m ON m.enrollment_id = e.enrollment_id
GROUP BY c.course_id, c.course_name
ORDER BY average_score DESC;

-- 7. Find students scoring at least 85 in any course.
SELECT DISTINCT s.student_name
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
JOIN marks m ON m.enrollment_id = e.enrollment_id
WHERE m.score >= 85;

-- 8. Find students whose score is above the overall average (subquery).
SELECT s.student_name, c.course_name, m.score
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
JOIN courses c ON c.course_id = e.course_id
JOIN marks m ON m.enrollment_id = e.enrollment_id
WHERE m.score > (SELECT AVG(score) FROM marks);

-- 9. Create a reusable view with student result details.
CREATE VIEW student_result_summary AS
SELECT s.student_id, s.student_name, d.department_name,
       c.course_name, e.semester, m.score
FROM students s
JOIN departments d ON d.department_id = s.department_id
JOIN enrollments e ON e.student_id = s.student_id
JOIN courses c ON c.course_id = e.course_id
JOIN marks m ON m.enrollment_id = e.enrollment_id;

-- 10. Read from the view.
SELECT * FROM student_result_summary;

-- 11. Update one student's mark (example; safe to rerun).
UPDATE marks
SET score = 90
WHERE enrollment_id = 1;

-- 12. Verify the updated mark.
SELECT enrollment_id, score
FROM marks
WHERE enrollment_id = 1;
