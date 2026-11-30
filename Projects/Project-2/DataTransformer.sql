CREATE DATABASE DataTransformer;
USE DataTransformer;
SHOW DATABASES;

-- ----------------------------
CREATE TABLE Customers(
CustomerID INT AUTO_INCREMENT PRIMARY KEY,
FirstName VARCHAR(100) NOT NULL,
LastName VARCHAR(100) NOT NULL,
Email VARCHAR(200) UNIQUE NOT NULL,
RegistrationDate DATE 
);

INSERT INTO Customers(Firstname, LastName, Email, RegistrationDate)
VALUES
('John', 'Doe', 'John@gmail.com', '2022-03-15'),
('Jane', 'Smith', 'jane@gmail.com', '2023-06-09'),
('Thea', 'Adore', 'Thea@gmail.com', '2026-11-27');

-- ------------------------------------------

CREATE TABLE Orders (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Orders
(OrderID, CustomerID, OrderDate, TotalAmount)
VALUES
(101, 1, '2023-07-01', 150.50),
(102, 2, '2023-07-03', 200.75),
(103, 3, '2026-11-15', 750.50);

DESC Orders;
-- -------------------------------------------


CREATE TABLE Employees (
    EmployeeID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Department VARCHAR(50),
    HireDate DATE,
    Salary DECIMAL(10,2)
);

INSERT INTO Employees
( FirstName, LastName, Department, HireDate, Salary)
VALUES
( 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000),
( 'Susan', 'Lee', 'HR', '2021-03-20', 55000);


-- Queries to Perform -----------

SELECT * FROM Customers c
INNER JOIN Orders o
ON c.CustomerID = o.CustomerID;

SELECT * FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID = o.CustomerID;

SELECT * FROM Customers c
RIGHT JOIN Orders o
ON c.CustomerID = o.CustomerID;

SELECT * FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID = o.CustomerID
UNION
SELECT * FROM Customers c
RIGHT JOIN Orders o
ON c.CustomerID = o.CustomerID;

SELECT * FROM Customers
WHERE CustomerID IN (
    SELECT CustomerID FROM Orders
    WHERE TotalAmount > (SELECT AVG(TotalAmount) FROM Orders )
);

SELECT * FROM Employees
WHERE Salary > ( SELECT AVG(Salary) FROM Employees );

SELECT OrderID,  YEAR(OrderDate) AS Year, MONTH(OrderDate) AS Month
FROM Orders;

SELECT OrderID, OrderDate, CURDATE() AS CurrentDate,
    DATEDIFF(CURDATE(), OrderDate) AS DateDifference
FROM Orders;

SELECT  OrderID,  DATE_FORMAT(OrderDate, '%d-%b-%Y') AS FormattedDate
FROM Orders;

SELECT EmployeeID, CONCAT(FirstName, ' ', LastName) AS FullName
FROM Employees;

SELECT OrderID, TotalAmount, SUM(TotalAmount) OVER (ORDER BY OrderDate) AS Total
FROM Orders;

SELECT OrderID,  TotalAmount, RANK() OVER (ORDER BY TotalAmount DESC) AS OrderRank
FROM Orders;

SELECT OrderID, TotalAmount,
    CASE
        WHEN TotalAmount > 1000 THEN '10% Off'
        WHEN TotalAmount > 500 THEN '5% Off'
        ELSE 'No Discount'
    END AS Discount
FROM Orders;

SELECT EmployeeID,  FirstName, LastName, Salary,
    CASE
        WHEN Salary >= 55000 THEN 'High'
        WHEN Salary >= 50000 THEN 'Medium'
        ELSE 'Low'
    END AS SalaryCategory
FROM Employees;

SELECT TRIM(Email) AS TrimmedEmail
FROM Customers;



