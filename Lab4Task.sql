USE Northwind;

--Q # 1
SELECT CustomerID , COUNT(OrderID) AS TotalOrders
FROM Orders
GROUP BY CustomerID;
GO
SELECT ProductID,SUM(Quantity) AS TotalQuantity
FROM[Order Details]
GROUP BY ProductID;
GO
SELECT ProductID , AVG(UnitPrice) AS AveragePrice
FROM[Order Details]
GROUP BY ProductID;
GO
SELECT SupplierID,MAX(UnitPrice) AS MaxPrice
FROM Products
GROUP BY SupplierID;
GO
SELECT SupplierID, MIN(UnitPrice) AS MinPrice
FROM Products
GROUP BY SupplierID;
GO 
-- Q # 2
SELECT CustomerID,COUNT(OrderID) AS TotalOrders
FROM Orders 
GROUP BY CustomerID
HAVING COUNT (OrderID) >6;
GO
SELECT ProductID,SUM(Quantity) AS TotalQuantity
FROM [Order Details]
GROUP BY ProductID
HAVING SUM(Quantity)>300;
GO
SELECT SupplierID,AVG(UnitPrice) AS AvgPrice
FROM Products
GROUP BY SupplierID
HAVING AVG(UnitPrice) > 50;
GO
-- Q # 3
SELECT ProductID AS [Product Code] , 
	   ProductName AS [Product Title] ,
	   UnitPrice AS [Price(USD)]
FROM Products;
GO
SELECT p.ProductName , s.CompanyName
FROM Products AS  p
JOIN Suppliers AS s
ON p.SupplierID = s.SupplierID;
GO
SELECT ProductName[Product Title],
	   UnitPrice[Price]
FROM Products p;
