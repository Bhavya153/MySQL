🎓 Student Management System – SQL Final Project

<p align="center">
<strong>A Database Management System built using MySQL</strong>
</p>

<p align="center">
<img src="https://img.shields.io/badge/Database-MySQL-blue?style=for-the-badge&logo=mysql" />
<img src="https://img.shields.io/badge/Language-SQL-orange?style=for-the-badge&logo=databricks" />
<img src="https://img.shields.io/badge/Project-Academic-green?style=for-the-badge" />
</p>

📌 About the Project

The Student Management System is a SQL-based database project developed as part of a Final Project.

The main objective of this project is to design and manage a relational database for a college or university. It stores and manages information about students, departments, courses, instructors, and student enrollments.

This project demonstrates practical knowledge of SQL queries, database creation, table relationships, CRUD operations, joins, subqueries, aggregate functions, and other SQL concepts.

🎯 Project Objectives
Create and manage a relational database using MySQL.
Store student and academic information.
Manage departments, courses, and instructors.
Track student course enrollments.
Perform CRUD operations.
Retrieve meaningful information using SQL queries.
Understand relationships between multiple database tables.
🛠️ Technologies Used
Technology	Purpose
MySQL	Database Management System
SQL	Query Language
MySQL Workbench	Database Development Tool
🗄️ Database Structure

Database Name: FinalProject

The project contains five main tables:

1. Students

Stores student information.

StudentID (Primary Key)
FirstName
LastName
Email
BirthDate
EnrollmentDate
2. Departments

Stores department information.

DepartmentID (Primary Key)
DepartmentName
3. Courses

Stores course information.

CourseID (Primary Key)
CourseName
DepartmentID (Foreign Key)
Credits
4. Instructors

Stores instructor information.

InstructorID (Primary Key)
FirstName
LastName
Email
DepartmentID (Foreign Key)
Salary
5. Enrollments

Stores student course enrollment details.

EnrollmentID (Primary Key)
StudentID (Foreign Key)
CourseID (Foreign Key)
EnrollmentDate
🔗 Database Relationships
One department can have multiple courses.
One department can have multiple instructors.
One student can enroll in multiple courses.
One course can have multiple students.
The Enrollments table connects Students and Courses.
📚 SQL Concepts Implemented

This project covers the following SQL concepts:

No.	SQL Concept	Description
1	CREATE DATABASE	Creating a database
2	CREATE TABLE	Creating database tables
3	INSERT	Adding records
4	SELECT	Retrieving records
5	UPDATE	Modifying records
6	DELETE	Removing records
7	WHERE	Filtering records
8	INNER JOIN	Retrieving matching records
9	LEFT JOIN	Retrieving all left-table records
10	GROUP BY	Grouping records
11	HAVING	Filtering grouped records
12	Aggregate Functions	COUNT, AVG, MAX
13	Subqueries	Nested SQL queries
14	String Functions	CONCAT
15	Date Functions	YEAR, TIMESTAMPDIFF
16	Window Functions	Running Total using OVER()
17	CASE Statement	Categorizing students
⚙️ How to Run the Project

Follow these steps to execute the project:

Install MySQL Server and MySQL Workbench.
Open MySQL Workbench.
Create a new SQL query tab.
Copy the SQL code from this project.
Execute the complete SQL script.
Refresh the Schemas panel.
Open the FinalProject database.
Explore the tables and execute the queries.
📊 Sample Data

The project includes sample records for:

3 Students
2 Departments
2 Courses
2 Instructors
2 Enrollments
🚀 Key Features
Student information management.
Department management.
Course management.
Instructor information management.
Student enrollment tracking.
CRUD operations on all five tables.
Advanced SQL queries for retrieving academic information.
Relational database design using primary and foreign keys.
🎓 Learning Outcomes

Through this project, I gained practical experience in:

Designing relational databases.
Creating tables with primary and foreign keys.
Performing CRUD operations.
Writing SQL queries using joins and subqueries.
Applying aggregate and date functions.
Understanding database relationships.
Retrieving and analyzing structured data.
👨‍💻 Author

Your Name

🎓 SQL Final Project
💻 Database: MySQL
📌 Project: Student Management System

<p align="center">
⭐ If you find this project useful, consider giving it a star!
</p>

<p align="center">
<strong>Made with ❤️ using MySQL</strong>
</p>