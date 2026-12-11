# Student Management System – MySQL Project

## Project overview
A beginner-friendly relational database project for managing students, departments,
courses, enrollments, and marks. It demonstrates table relationships, constraints,
sample data, and common SQL queries.

## Technologies
- MySQL 8.0+
- MySQL Workbench (recommended) or MySQL command-line client

## Database structure
- `departments`: department master data
- `students`: student details; each student belongs to a department
- `courses`: course names and credit values
- `enrollments`: maps students to courses and semesters
- `marks`: one score per enrollment

## How to run
1. Install MySQL Server and MySQL Workbench.
2. Open MySQL Workbench and connect to your local MySQL server.
3. Open `student_management.sql`.
4. Execute the whole script (lightning bolt icon).
5. In the Schemas panel, refresh and open `student_management`.
6. Run `SELECT * FROM student_result_summary;` to view the joined result data.

The script creates the database, drops and recreates its project tables, inserts
sample records, and runs demonstration queries. Run it only in a practice database:
rerunning it resets the project's tables and sample data.

## SQL concepts demonstrated
- DDL: `CREATE DATABASE`, `CREATE TABLE`, `CREATE VIEW`, `DROP VIEW`, `DROP TABLE`
- DML: `INSERT`, `UPDATE`
- Queries: `SELECT`, `WHERE`, `ORDER BY`
- Aggregation: `COUNT`, `AVG`, `GROUP BY`
- Joins: `INNER JOIN`, `LEFT JOIN`
- Subquery
- Constraints: primary key, foreign key, unique, not null, check

## Example project questions
1. How many students are in each department?
2. What is each student's score in each course?
3. Which courses have the highest average score?
4. Which students scored above the overall class average?

## Important
This is a practice project with fictional sample data. Run it yourself, understand
the queries, and make any changes you can explain before adding it to your GitHub
portfolio or sharing it as evidence in an application.
