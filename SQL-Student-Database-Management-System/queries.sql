-- Student Database Management System
-- Practical SQL queries using MySQL 8.0+
USE student_management;

-- 1. Display all student records
SELECT * FROM students;

-- 2. Filter students admitted after 2022
SELECT student_id, student_name, admission_year
FROM students
WHERE admission_year > 2022;

-- 3. Sort students alphabetically
SELECT student_id, student_name
FROM students
ORDER BY student_name ASC;

-- 4. Count students in each department (LEFT JOIN)
SELECT
    d.department_name,
    COUNT(s.student_id) AS total_students
FROM departments AS d
LEFT JOIN students AS s
    ON d.department_id = s.department_id
GROUP BY d.department_id, d.department_name
ORDER BY d.department_name;

-- 5. Display each student with their department (INNER JOIN)
SELECT
    s.student_name,
    d.department_name
FROM students AS s
INNER JOIN departments AS d
    ON s.department_id = d.department_id;

-- 6. Display students, enrolled courses, semesters and marks
SELECT
    s.student_name,
    c.course_name,
    e.semester,
    e.marks
FROM enrollments AS e
INNER JOIN students AS s
    ON e.student_id = s.student_id
INNER JOIN courses AS c
    ON e.course_id = c.course_id
ORDER BY s.student_name, e.semester;

-- 7. Calculate average marks for each course
SELECT
    c.course_name,
    ROUND(AVG(e.marks), 2) AS average_marks
FROM courses AS c
INNER JOIN enrollments AS e
    ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;

-- 8. Show courses whose average mark is above 80 (HAVING)
SELECT
    c.course_name,
    ROUND(AVG(e.marks), 2) AS average_marks
FROM courses AS c
INNER JOIN enrollments AS e
    ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
HAVING AVG(e.marks) > 80;

-- 9. Find students with marks above the overall average (subquery)
SELECT DISTINCT
    s.student_id,
    s.student_name
FROM students AS s
INNER JOIN enrollments AS e
    ON s.student_id = e.student_id
WHERE e.marks > (
    SELECT AVG(marks)
    FROM enrollments
);

-- 10. Find the highest mark in each semester
SELECT
    semester,
    MAX(marks) AS highest_mark
FROM enrollments
GROUP BY semester
ORDER BY semester;

-- 11. Update an email address (example DML operation)
UPDATE students
SET email = 'aarav.sharma@example.com'
WHERE student_id = 101;

-- 12. Verify the updated student record
SELECT student_id, student_name, email
FROM students
WHERE student_id = 101;

-- 13. Example DELETE statement (commented to preserve sample data)
-- DELETE FROM enrollments
-- WHERE enrollment_id = 8;

-- 14. Create a reusable student marks report view
CREATE OR REPLACE VIEW student_marks_report AS
SELECT
    s.student_id,
    s.student_name,
    c.course_name,
    e.semester,
    e.marks
FROM enrollments AS e
INNER JOIN students AS s
    ON e.student_id = s.student_id
INNER JOIN courses AS c
    ON e.course_id = c.course_id;

-- 15. Query the view
SELECT * FROM student_marks_report;
