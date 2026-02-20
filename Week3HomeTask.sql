USE Northwind;
GO
SELECT OrderID, CustomerID,OrderDate,RequiredDate,ShippedDate
FROM Orders
WHERE ShippedDate > RequiredDate;
GO
SELECT DISTINCT Country
FROM Employees;
GO
SELECT EmployeeID , FirstName,LastName
FROM Employees
WHERE ReportsTo IS Null;
GO
SELECT ProductName
FROM Products
WHERE Discontinued = 1;
GO
SELECT DISTINCT OrderID
FROM [Order Details] 
WHERE Discount = 0;
GO
SELECT CustomerID,CompanyName
FROM Customers
WHERE Region IS NULL;
GO
SELECT CompanyName,Phone,Country 
From Customers
WHERE Country IN ('UK','USA');
GO
SELECT CompanyName , HomePage 
FROM Suppliers
WHERE HomePage IS NOT NULL;
GO
SELECT DISTINCT c.Country 
FROM Orders o 
JOIN Customers c ON o.CustomerID = c.CustomerID
WHERE YEAR (o.OrderDate) = 1997;
GO
SELECT CustomerID
FROM Orders
WHERE ShippedDate IS NULL;
GO
SELECT SupplierID,CompanyName,City
FROM Suppliers;
GO
SELECT EmployeeID,FirstName , LastName , Country 
FROM Employees
WHERE City='London';
GO
SELECT ProductName
FROM Products
WHERE Discontinued = 0;
GO
SELECT DISTINCT OrderID
FROM [Order Details]
WHERE Discount <= 0.1;
GO
SELECT EmployeeID , FirstName , LastName ,HomePhone,Extention
FROM Employees
WHERE Region IS NULL;
GO