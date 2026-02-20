CREATE DATABASE LabWeek3
GO
CREATE TABLE Student( 
RegistrationNumber varchar(80),
FirstName varchar(80),
LastName varchar(80),
GPA Float ,
Contact INT PRIMARY KEY);
GO
INSERT INTO Student(RegistrationNumber,FirstName,LastName,GPA,Contact)
VALUES 
('20','Amina','Amjad',3.4,0920),
('21','Manahil','Khan',null,7822),
('22','Aiman','Gillani',3.6,9282),
('23','Maheen','Ayesha',null,9822),
('24','Sania','Aslam',3.8,9222);
GO
SELECT * FROM Student
GO
SELECT GPA FROM Student
GO
SELECT * FROM Student
WHERE GPA > 3.5
GO
SELECT * FROM Student
WHERE GPA <= 3.5
GO
SELECT FirstName + ' ' + LastName AS FullName FROM Student;
GO
USE Northwind;

SELECT OrderID,ProductID,UnitPrice * Quantity AS TotalPrice
FROM[Order Details];
GO
SELECT OrderID,ProductID,UnitPrice + 10 AS UnitPriceTax
FROM[Order Details];
GO
SELECT OrderID,ProductID,UnitPrice - 10 AS DiscountPrice
FROM[Order Details];
GO
SELECT OrderID,ProductID,UnitPrice / 2 As MeanPrice
FROM[Order Details];
GO
SELECT ProductName, UnitPrice
FROM Products
WHERE UnitPrice > 20;
GO
SELECT ProductName,UnitPrice
FROM Products
WHERE UnitPrice < 20;
GO
SELECT ProductName,UnitPrice
FROM Products
WHERE UnitPrice = 30;
GO
SELECT ProductName,UnitPrice
FROM Products
WHERE UnitPrice >= 30;
GO
SELECT ProductName,UnitPrice
FROM Products
WHERE UnitPrice <= 30;
GO
SELECT ProductName,UnitPrice,UnitsInStock
FROM Products 
WHERE UnitPrice >= 10 AND UnitsInStock > 0;
GO
SELECT ProductName,UnitPrice,UnitsInStock
FROM Products 
WHERE UnitPrice >= 30 AND NOT UnitsInStock = 0;
GO
SELECT ProductName,UnitPrice,UnitsInStock
FROM Products 
WHERE UnitsInStock < 5 OR UnitsInStock = 0;
GO
SELECT ProductName, UnitPrice
FROM Products
WHERE (UnitPrice > 30 OR UnitPrice < 50) AND UnitsInStock > 20;
GO
SELECT ProductName, UnitPrice
FROM Products
WHERE UnitPrice > 30 OR UnitPrice < 50 AND UnitsInStock > 20;
GO
SELECT ProductName, UnitPrice, NULL AS Discount, UnitPrice + NULL AS Result
FROM Products;
GO
SELECT ProductName,ProductID,UnitPrice , NUll AS Discount ,UnitPrice+ NULL As DiscountPrice
FROM Products;
GO
SELECT DISTINCT Country
FROM Customers;
GO
SELECT ProductName, UnitPrice
FROM Products
ORDER BY UnitPrice DESC;
GO
SELECT CustomerID,CompanyName,Country 
FROM Customers
ORDER BY CustomerID;
GO
SELECT CustomerID,CompanyName,Country 
FROM Customers
ORDER BY CustomerID DESC;
GO
SELECT TOP 10 ProductName, UnitPrice
FROM Products
ORDER BY UnitPrice DESC;
GO
SELECT TOP 5 CustomerID,CompanyName,Country 
FROM Customers
ORDER BY CustomerID;
GO
SELECT TOP 5 CustomerID,CompanyName,Country 
FROM Customers
ORDER BY CustomerID DESC;
GO