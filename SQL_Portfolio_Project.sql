-- SQL Portfolio Project: Online Retail Store

-- 1. Create Tables
CREATE TABLE Customers (
  CustomerID INT PRIMARY KEY,
  Name VARCHAR(50),
  City VARCHAR(50),
  Age INT
);

CREATE TABLE Products (
  ProductID INT PRIMARY KEY,
  ProductName VARCHAR(50),
  Category VARCHAR(50),
  Price DECIMAL(10,2)
);

CREATE TABLE Orders (
  OrderID INT PRIMARY KEY,
  CustomerID INT,
  ProductID INT,
  Quantity INT,
  OrderDate DATE,
  FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
  FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- 2. Insert Data
INSERT INTO Customers VALUES 
(1, 'Alex', 'Toronto', 30),
(2, 'Priya', 'Calgary', 25),
(3, 'John', 'Vancouver', 35),
(4, 'Sara', 'Montreal', 28);

INSERT INTO Products VALUES 
(101, 'iPhone', 'Mobile', 900),
(102, 'Laptop', 'Electronics', 1200),
(103, 'Headphones', 'Accessories', 150);

INSERT INTO Orders VALUES
(1001, 1, 101, 1, '2025-09-01'),
(1002, 2, 103, 2, '2025-09-02'),
(1003, 1, 102, 1, '2025-09-05'),
(1004, 3, 103, 3, '2025-09-06');

-- 3. Queries

-- List all customers from Toronto
SELECT * FROM Customers WHERE City = 'Toronto';

-- Find total sales amount for each order
SELECT o.OrderID, c.Name, p.ProductName,
       (p.Price * o.Quantity) AS TotalAmount
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN Products p ON o.ProductID = p.ProductID;

-- Find the top 2 customers by total spending
SELECT c.Name, SUM(p.Price * o.Quantity) AS TotalSpent
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN Products p ON o.ProductID = p.ProductID
GROUP BY c.Name
ORDER BY TotalSpent DESC
LIMIT 2;

-- Show total sales by product category
SELECT p.Category, SUM(p.Price * o.Quantity) AS TotalSales
FROM Orders o
JOIN Products p ON o.ProductID = p.ProductID
GROUP BY p.Category;

-- List customers who have not placed any orders
SELECT c.Name
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;
