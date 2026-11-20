🗄️ DataDigger – SQL Database Management System

<p align="center">
<img src="https://img.shields.io/badge/Database-MySQL-blue?style=for-the-badge&logo=mysql&logoColor=white" />
<img src="https://img.shields.io/badge/Language-SQL-orange?style=for-the-badge" />
<img src="https://img.shields.io/badge/Project-Beginner%20Friendly-success?style=for-the-badge" />
</p>

📌 About The Project

DataDigger is a MySQL-based database management project designed to manage customers, orders, products, and order details efficiently.

This project demonstrates fundamental SQL operations, including database creation, table management, data manipulation, filtering, sorting, aggregate functions, and relationships using foreign keys.

It is a practical project for understanding how relational databases work in real-world applications.

🎯 Project Objectives
Create and manage a relational database using MySQL.
Store and manage customer information.
Maintain customer orders and order details.
Manage product information, pricing, and stock.
Perform CRUD operations (Create, Read, Update, Delete).
Analyze sales data using aggregate functions.
Establish relationships between tables using primary and foreign keys.
🛠️ Technologies Used
Technology	Purpose
MySQL	Database Management System
SQL	Query Language
MySQL Workbench	Query Execution (Optional)
🗂️ Database Structure

Database Name: DataDigger

The database consists of four main tables:

1. 👤 Customers

Stores customer information.

Column	Data Type	Description
Cust_ID	INT	Primary Key, Auto Increment
Name	VARCHAR(100)	Customer Name
Email	VARCHAR(200)	Unique Email
Address	VARCHAR(200)	Customer Address
2. 📦 Orders

Stores customer order information.

Column	Data Type	Description
OrderID	INT	Primary Key, Auto Increment
Cust_ID	INT	Foreign Key
OrderDate	DATE	Order Date
TotalAmt	DECIMAL(10,2)	Total Order Amount
3. 💻 Products

Stores product details and inventory information.

Column	Data Type	Description
ProductID	INT	Primary Key, Auto Increment
ProductName	VARCHAR(100)	Product Name
Price	DECIMAL(10,2)	Product Price
Stock	INT	Available Stock
4. 🧾 OrderDetails

Stores individual products associated with each order.

Column	Data Type	Description
OrderDetailID	INT	Primary Key, Auto Increment
OrderID	INT	Foreign Key
ProductID	INT	Foreign Key
Quantity	INT	Product Quantity
SubTotal	DECIMAL(10,2)	Subtotal Amount
🔗 Database Relationships

The project uses primary keys and foreign keys to maintain relationships between tables.

text
       Customers
           |
           | 1 : Many
           |
         Orders
           |
           | 1 : Many
           |
      OrderDetails
           |
           | Many : 1
           |
        Products


Relationships:

One customer can place multiple orders.
One order can contain multiple order details.
One product can appear in multiple order details.
⚡ SQL Concepts Implemented

This project covers the following SQL concepts:

SQL Concept	Implementation
CREATE DATABASE	Creating DataDigger
USE	Selecting the database
SHOW DATABASES	Viewing databases
CREATE TABLE	Creating four tables
INSERT INTO	Inserting records
SELECT	Retrieving records
UPDATE	Modifying existing records
DELETE	Removing records
WHERE	Filtering records
ORDER BY	Sorting product prices
BETWEEN	Filtering price ranges
AND	Applying multiple conditions
UNIQUE	Preventing duplicate emails
PRIMARY KEY	Identifying unique records
FOREIGN KEY	Establishing table relationships
AUTO_INCREMENT	Automatically generating IDs
MAX()	Finding maximum values
MIN()	Finding minimum values
AVG()	Calculating average order amount
SUM()	Calculating total revenue
COUNT()	Counting product sales
GROUP BY	Grouping sales records
LIMIT	Displaying top 3 products
📊 Key SQL Queries & Analysis

Some important operations performed in this project:

1. Find the highest order amount

sql
SELECT MAX(TotalAmt) AS HighestOrder
FROM Orders;


2. Calculate the average order amount

sql
SELECT AVG(TotalAmt) AS AvgOrder
FROM Orders;


3. Calculate total revenue from order details

sql
SELECT SUM(SubTotal) AS TotalRevenue
FROM OrderDetails;


4. Find the top 3 best-selling products

sql
SELECT ProductID, SUM(Quantity) AS Total_Quantity
FROM OrderDetails
GROUP BY ProductID
ORDER BY Total_Quantity DESC
LIMIT 3;


5. Find products within a specific price range

sql
SELECT *
FROM Products
WHERE Price BETWEEN 500 AND 2000;


6. Count how many times a product was sold

sql
SELECT ProductID, COUNT(*) AS Times_Sold
FROM OrderDetails
WHERE ProductID = 2
GROUP BY ProductID;

🚀 How to Run the Project
Install MySQL Server on your system.
Open MySQL Workbench or your preferred SQL editor.
Create a new SQL query.
Copy the SQL commands from the project file.
Execute the commands in sequence.
Explore the tables and run the queries to see the results.
📁 Project Structure
text
DataDigger/
│
├── README.md
│
└── DataDigger.sql

🌟 Key Features
Customer information management.
Order creation and tracking.
Product and inventory management.
Order detail tracking.
Sales and revenue analysis.
Data filtering and sorting.
Relational database implementation.
Aggregate-based business insights.
📚 Learning Outcomes

Through this project, I gained practical experience in:

Understanding relational database concepts.
Writing SQL queries from scratch.
Creating tables with constraints.
Implementing primary and foreign key relationships.
Performing CRUD operations.
Using aggregate functions for data analysis.
Managing and analyzing structured data.
🔮 Future Improvements
Add a Suppliers table.
Implement stock updates automatically after orders.
Add JOIN queries to generate detailed sales reports.
Implement stored procedures and triggers.
Add customer-wise revenue analysis.
Create a dashboard for sales visualization.
👨‍💻 Author

Created as a SQL Learning Project

DataDigger – Digging Deeper into Data with SQL!

<p align="center">
⭐ If you find this project useful, consider giving it a star! ⭐
</p>