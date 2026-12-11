# Student Database Management System (SQL)

A beginner-level relational database mini-project using MySQL 8.0+. It stores student, department, course, and enrollment information and demonstrates common SQL operations.

## Project files

- `schema_and_sample_data.sql` — creates the database and four related tables, adds primary-key and foreign-key constraints, and inserts sample records.
- `queries.sql` — demonstrates filtering, sorting, joins, aggregate functions, GROUP BY, HAVING, a subquery, UPDATE, and a view.

## Database design

- **departments** stores department names.
- **students** stores student information and the student's department.
- **courses** stores course names, departments, and credits.
- **enrollments** connects students and courses and stores semester and marks.

Primary keys identify each record. Foreign keys maintain relationships between tables. Unique constraints prevent duplicate email addresses and duplicate student-course-semester enrollments.

## Requirements

- MySQL Server 8.0.16 or later
- MySQL Workbench or the MySQL command-line client

## How to run

1. Open MySQL Workbench and connect to your local MySQL server.
2. Open and execute `schema_and_sample_data.sql`.
3. Open and execute `queries.sql`.
4. Review the result grids for each SELECT statement.

You can also run the files from a terminal:

```bash
mysql -u root -p < schema_and_sample_data.sql
mysql -u root -p student_management < queries.sql
```

## Concepts demonstrated

DDL: CREATE DATABASE, CREATE TABLE, CREATE VIEW.

DML: INSERT, UPDATE, and an example DELETE statement (commented out to preserve sample data).

Queries: SELECT, WHERE, ORDER BY, INNER JOIN, LEFT JOIN, GROUP BY, HAVING, aggregate functions, and subqueries.

## Important note

This is a learning/demo database. The records are fictional sample data. Run the scripts yourself, inspect the results, and understand the queries before using this project as evidence of your SQL skills.
