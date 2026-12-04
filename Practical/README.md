📚 Library Management System – SQL Project

<p align="center">
<b>A Database Management Project Using MySQL</b><br>
Efficiently manage books, authors, members, and borrowing transactions using SQL.
</p>

📌 About the Project

The Library Management System is a database project developed using MySQL to manage library operations efficiently.

This project maintains records of books, authors, library members, and borrowing transactions. It demonstrates essential SQL concepts, including CRUD operations, joins, subqueries, aggregate functions, window functions, and conditional expressions.

The main objective is to organize library data, track book availability, manage borrowing records, and calculate fines.

🎯 Project Objectives
Manage book and author information.
Maintain member registration details.
Track book borrowing and returning activities.
Update available book copies.
Calculate late return fines.
Identify the most borrowed books.
Generate useful reports using SQL queries.
🛠️ Technologies Used
Technology	Purpose
MySQL	Database Management System
SQL	Database queries and operations
MySQL Workbench	Database development and execution
🗄️ Database Structure

Database Name: LibraryDB

The project consists of four main tables:

1. 📖 Books

Stores information about books available in the library.

book_id (Primary Key)
title
author_id (Foreign Key)
category
isbn
published_date
price
available_copies
2. ✍️ Authors

Stores information about book authors.

author_id (Primary Key)
name
email
3. 👥 Members

Stores registered library member details.

member_id (Primary Key)
name
email
phone_number
membership_date
4. 🔄 Transactions

Stores book borrowing and returning records.

transaction_id (Primary Key)
member_id (Foreign Key)
book_id (Foreign Key)
borrow_date
return_date
fine_amount
🔗 Database Relationships
One author can write multiple books.
One member can have multiple borrowing transactions.
One book can appear in multiple borrowing transactions.

Relationship Structure:

Authors → Books

Members → Transactions ← Books

⚙️ SQL Concepts Implemented

This project covers the following SQL concepts:

No.	Concepts	Operations
1	Database Creation	CREATE DATABASE, CREATE TABLE
2	CRUD Operations	INSERT, UPDATE, DELETE, SELECT
3	SQL Clauses	WHERE, HAVING, LIMIT
4	SQL Operators	AND, OR, NOT
5	Sorting & Grouping	ORDER BY, GROUP BY
6	Aggregate Functions	SUM, AVG, MAX, MIN, COUNT
7	Constraints	PRIMARY KEY, FOREIGN KEY
8	Joins	INNER, LEFT, RIGHT, FULL OUTER JOIN equivalent
9	Subqueries	Nested SELECT queries
10	Date Functions	YEAR, DATEDIFF, DATE_FORMAT
11	String Functions	UPPER, TRIM, COALESCE
12	Window Functions	RANK, COUNT OVER, AVG OVER
13	CASE Expressions	Conditional data classification
🚀 Key Features
Book Management: Insert, update, delete, and retrieve book details.
Author Management: Maintain author information and connect authors with books.
Member Management: Register, update, and manage library members.
Borrowing Management: Track book borrowing and returning activities.
Availability Tracking: Update available book copies.
Fine Calculation: Calculate fines for late book returns.
Book Ranking: Identify the most frequently borrowed books.
Membership Status: Classify members as Active or Inactive.
Book Classification: Categorize books as New Arrival, Classic, or Regular.
Library Reports: Generate reports using grouping and aggregate functions.
📊 Sample SQL Queries

1. Retrieve all available books

sql
SELECT *
FROM Books
WHERE available_copies > 0;


2. Find the top 5 most expensive books

sql
SELECT *
FROM Books
ORDER BY price DESC
LIMIT 5;


3. Find the most borrowed book

sql
SELECT book_id, COUNT(*) AS total_borrowed
FROM Transactions
GROUP BY book_id
ORDER BY total_borrowed DESC
LIMIT 1;


4. Display members with their borrowing details

sql
SELECT m.name, t.book_id, t.borrow_date
FROM Members m
LEFT JOIN Transactions t
ON m.member_id = t.member_id;

📁 Project Structure
text
Library-Management-System/
│
├── README.md
│
└── SQL/
    ├── database_creation.sql
    ├── insert_data.sql
    ├── update_delete.sql
    └── queries.sql

▶️ How to Run the Project
Install MySQL Server and MySQL Workbench.
Open MySQL Workbench.
Create the database named LibraryDB.
Execute the table creation queries.
Insert sample records into all four tables.
Execute UPDATE and DELETE operations.
Run the SQL queries to explore the database functionalities.
🎓 Learning Outcomes

Through this project, I gained practical knowledge of:

Relational database design.
Primary and foreign key relationships.
Writing efficient SQL queries.
Managing database records using CRUD operations.
Retrieving data using different types of joins.
Working with aggregate and window functions.
Applying date, string, and conditional functions.
🔮 Future Enhancements
Develop a frontend using HTML, CSS, and JavaScript.
Integrate the database with Python or Java.
Add an automated book reservation system.
Implement login authentication for members and administrators.
Generate automated library reports.
👨‍💻 Author

Developed as a SQL Database Management Project

Exploring database management and strengthening SQL skills through practical implementation.

⭐ If you find this project useful, consider giving the repository a star!

Thank you for visiting! 📚