🏢 DataTransformer – Corporate Data Analysis System

<p align="center">
<b>A SQL-based Corporate Data Analysis Project using MySQL</b>
</p>

<p align="center">
<img src="https://img.shields.io/badge/Database-MySQL-blue?style=for-the-badge&logo=mysql" />
<img src="https://img.shields.io/badge/Language-SQL-orange?style=for-the-badge" />
<img src="https://img.shields.io/badge/Project-Data%20Analysis-green?style=for-the-badge" />
</p>

📌 About The Project

DataTransformer is a Corporate Data Analysis System developed using MySQL. This project focuses on managing and analyzing corporate data through SQL queries and database operations.

It uses three main tables — Customers, Orders, and Employees — to perform different SQL operations, retrieve meaningful information, and analyze business data.

The project demonstrates practical applications of SQL concepts, including joins, subqueries, aggregate functions, date functions, string functions, window functions, and conditional statements.

🎯 Project Objectives
Create and manage a relational database using MySQL.
Store customer, order, and employee information.
Retrieve related data using different JOIN operations.
Perform data analysis using subqueries.
Apply date and string manipulation functions.
Calculate running totals and rank orders.
Categorize employee salaries and assign order discounts using CASE statements.
🛠️ Technologies Used
Technology	Purpose
MySQL	Database Management System
SQL	Data Definition and Data Manipulation
MySQL Workbench	SQL Query Execution
🗄️ Database Structure

Database Name: DataTransformer

The database consists of three tables:

1. Customers

Stores customer information.

Column Name	Data Type	Description
CustomerID	INT	Primary Key, Auto Increment
FirstName	VARCHAR(100)	Customer First Name
LastName	VARCHAR(100)	Customer Last Name
Email	VARCHAR(200)	Unique Email Address
RegistrationDate	DATE	Customer Registration Date
2. Orders

Stores customer order information.

Column Name	Data Type	Description
OrderID	INT	Primary Key, Auto Increment
CustomerID	INT	Foreign Key
OrderDate	DATE	Date of Order
TotalAmount	DECIMAL(10,2)	Total Order Amount
3. Employees

Stores employee information.

Column Name	Data Type	Description
EmployeeID	INT	Primary Key, Auto Increment
FirstName	VARCHAR(50)	Employee First Name
LastName	VARCHAR(50)	Employee Last Name
Department	VARCHAR(50)	Employee Department
HireDate	DATE	Employee Joining Date
Salary	DECIMAL(10,2)	Employee Salary
🔗 Database Relationship
Each customer can have multiple orders.
CustomerID in the Orders table references CustomerID in the Customers table.
Employees' information is stored separately in the Employees table.
📚 SQL Concepts Implemented

This project covers the following 17 SQL operations:

1. JOIN Operations
INNER JOIN – Retrieves matching customers and orders.
LEFT JOIN – Retrieves all customers and their orders, if available.
RIGHT JOIN – Retrieves all orders and their corresponding customers, if available.
FULL OUTER JOIN – Combines LEFT JOIN and RIGHT JOIN using UNION.
2. Subqueries
Find customers whose orders are greater than the average order amount.
Find employees earning more than the average salary.
3. Date Functions
YEAR() – Extracts the year from OrderDate.
MONTH() – Extracts the month from OrderDate.
DATEDIFF() – Calculates the difference between dates.
CURDATE() – Retrieves the current date.
DATE_FORMAT() – Formats dates into a readable format.
4. String Functions
CONCAT() – Combines FirstName and LastName.
TRIM() – Removes extra spaces from email addresses.
5. Window Functions
SUM() OVER() – Calculates the running total of orders.
RANK() – Ranks orders according to TotalAmount.
6. Conditional Statements
CASE – Assigns discounts based on order amounts.
CASE – Categorizes employee salaries as High, Medium, or Low.
📂 Project Structure
text
DataTransformer/
│
├── README.md
│
└── DataTransformer.sql
    ├── Database Creation
    ├── Table Creation
    ├── Data Insertion
    └── SQL Queries

⚙️ How To Run The Project
Install MySQL Server and MySQL Workbench.
Open MySQL Workbench.
Create a new SQL query tab.
Copy the SQL code from DataTransformer.sql.
Execute the script.
View the created database and tables.
Run individual SQL queries to see the results.
📊 Sample Data

The project includes sample records for:

Customers: John Doe, Jane Smith, and Thea Adore.
Orders: Three sample orders with different order amounts.
Employees: Mark Johnson (Sales) and Susan Lee (HR).
💡 Key Learnings

Through this project, I gained practical experience in:

Relational database creation and management.
Primary keys and foreign key constraints.
SQL JOIN operations.
Nested queries and aggregate functions.
Date and string manipulation.
Window functions and ranking.
Conditional logic using CASE statements.
Retrieving and analyzing business information.
🚀 Future Improvements
Add more customer, order, and employee records.
Create additional business analysis queries.
Introduce department-wise salary analysis.
Generate sales reports and business insights.
Build visual dashboards using Power BI.
👩‍💻 Author

Created as a SQL Database and Data Analysis Project.

⭐ If you find this project useful, feel free to explore and learn from it!

Thank you for visiting DataTransformer!