CREATE DATABASE DataDigger;
USE DataDigger;
SHOW DATABASES;

-- ----CUSTOMER TABLE----

CREATE TABLE Customers(
Cust_ID INT AUTO_INCREMENT PRIMARY KEY,
Name VARCHAR(100) NOT NULL,
Email VARCHAR(200) UNIQUE NOT NULL,
Address VARCHAR(200) NOT NULL
);

INSERT INTO Customers (Name, Email, Address)
VALUES
('Alice','Alice12@gmail.com','Rajkot'),
('David','David@gmail.com','Ahemdabad'),
('Althea','Theadore@gmail.com','Rajkot'),
('Jimmy','mrBeast@gmail.com','Jamnagar'),
('John','John@gmail.com','Bihar'),
('Preston','Preston@gmail.com','Rajkot');

SELECT * FROM Customers;

UPDATE Customers
SET Address = 'Goa'
WHERE Cust_ID = 6;

DELETE FROM Customers
WHERE Cust_ID = 5;

SELECT * FROM Customers
WHERE Name = 'Alice';



-- ----ORDER TABLE----

CREATE TABLE Orders (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    Cust_ID INT NOT NULL,
    OrderDate DATE NOT NULL,
    TotalAmt DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (Cust_ID) REFERENCES Customers(Cust_ID)
);


INSERT INTO Orders (Cust_ID, OrderDate, TotalAmt)
VALUES
(1, '2026-11-18', 2500),
(2, '2026-11-15', 4500),
(3, '2026-11-10', 1500),
(4, '2026-11-05', 3200),
(6, '2026-10-11', 5000);

SELECT * FROM Orders;

SELECT * FROM Orders WHERE Cust_ID = 1;

UPDATE Orders
SET TotalAmt = 3000.00
WHERE OrderID = 2;

DELETE FROM Orders WHERE OrderID = 5;

SELECT * FROM Orders
WHERE OrderDate >= '2026-10-21' AND OrderDate <= '2026-11-20';

SELECT MAX(TotalAmt) AS HighestOrder
FROM Orders;

SELECT MIN(TotalAmt) AS LowestOrder
FROM Orders;

SELECT AVG(TotalAmt) AS AvgOrder
FROM Orders;



-- -----------PRODUCT TABLEE----------

CREATE TABLE Products (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    Stock INT NOT NULL
);

INSERT INTO Products (ProductName, Price, Stock)
VALUES
('Laptop', 55000, 10),
('Mouse', 500, 25),
('Keyboard', 1200, 15),
('Monitor', 15000, 8),
('Headphones', 2000, 20);

SELECT * FROM Products;

SELECT * FROM Products
ORDER BY Price DESC;

UPDATE Products
SET Price = 600.00
WHERE ProductID = 2;

DELETE FROM Products
WHERE Stock = 0;

SELECT *FROM Products
WHERE Price BETWEEN 500 AND 2000;

SELECT MAX(Price) AS HighestPrice, MIN(Price) AS LowestPrice
FROM Products;

CREATE TABLE OrderDetails (
    OrderDetailID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    SubTotal DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (OrderID)
    REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID)
    REFERENCES Products(ProductID)
);

INSERT INTO OrderDetails(OrderID, ProductID, Quantity, SubTotal)
VALUES
(1, 1, 1, 55000.00),
(1, 2, 2, 1200.00),
(2, 3, 2, 2400.00),
(3, 4, 1, 15000.00),
(4, 5, 2, 4000.00);

SELECT * FROM OrderDetails
WHERE OrderID = 1;

SELECT SUM(SubTotal) AS TotalRevenue
FROM OrderDetails;

SELECT ProductID, SUM(Quantity) AS Total_Quantity FROM OrderDetails
GROUP BY ProductID
ORDER BY Total_Quantity DESC
LIMIT 3;

SELECT ProductID, COUNT(*) AS Times_Sold FROM OrderDetails
WHERE ProductID = 2
GROUP BY ProductID;
