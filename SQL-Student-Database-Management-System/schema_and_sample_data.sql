-- Student Database Management System
-- Target database: MySQL 8.0.16+
-- Run this file first.

CREATE DATABASE IF NOT EXISTS student_management;
USE student_management;

CREATE TABLE IF NOT EXISTS departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    department_id INT NOT NULL,
    admission_year INT NOT NULL,
    CONSTRAINT fk_students_department
        FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);

CREATE TABLE IF NOT EXISTS courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    department_id INT NOT NULL,
    credits INT NOT NULL,
    CONSTRAINT chk_course_credits CHECK (credits BETWEEN 1 AND 6),
    CONSTRAINT fk_courses_department
        FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);

CREATE TABLE IF NOT EXISTS enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    semester INT NOT NULL,
    marks DECIMAL(5,2),
    CONSTRAINT chk_enrollment_semester CHECK (semester BETWEEN 1 AND 8),
    CONSTRAINT chk_enrollment_marks CHECK (marks IS NULL OR marks BETWEEN 0 AND 100),
    CONSTRAINT uq_student_course_semester UNIQUE (student_id, course_id, semester),
    CONSTRAINT fk_enrollments_student
        FOREIGN KEY (student_id)
        REFERENCES students(student_id),
    CONSTRAINT fk_enrollments_course
        FOREIGN KEY (course_id)
        REFERENCES courses(course_id)
);

-- Sample departments
INSERT IGNORE INTO departments (department_id, department_name) VALUES
(1, 'Computer Science'),
(2, 'Electronics'),
(3, 'Mechanical');

-- Sample students
INSERT IGNORE INTO students
    (student_id, student_name, email, department_id, admission_year)
VALUES
(101, 'Aarav Sharma', 'aarav@example.com', 1, 2024),
(102, 'Diya Reddy', 'diya@example.com', 1, 2023),
(103, 'Kabir Patel', 'kabir@example.com', 2, 2024),
(104, 'Meera Nair', 'meera@example.com', 3, 2022),
(105, 'Ishaan Rao', 'ishaan@example.com', 2, 2023);

-- Sample courses
INSERT IGNORE INTO courses (course_id, course_name, department_id, credits) VALUES
(201, 'Database Management Systems', 1, 4),
(202, 'Programming Fundamentals', 1, 3),
(203, 'Digital Electronics', 2, 4),
(204, 'Engineering Mechanics', 3, 3);

-- Sample student course enrollments and marks
INSERT IGNORE INTO enrollments
    (enrollment_id, student_id, course_id, semester, marks)
VALUES
(1, 101, 201, 1, 88.50),
(2, 101, 202, 1, 91.00),
(3, 102, 201, 1, 79.00),
(4, 102, 202, 1, 84.50),
(5, 103, 203, 1, 86.00),
(6, 104, 204, 1, 73.50),
(7, 105, 203, 1, 90.00),
(8, 101, 201, 2, 92.00);

-- Verify sample data
SELECT * FROM departments;
SELECT * FROM students;
SELECT * FROM courses;
SELECT * FROM enrollments;
