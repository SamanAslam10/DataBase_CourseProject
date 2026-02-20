--Q # 1
select ProductName
from Products 
where UnitPrice > (select AVG(UnitPrice) from Products);
GO
--Q # 2
select * from Orders;
GO
select ShippedDate , COUNT(OrderID) AS NumberOfOrders
from Orders
where ShippedDate is not null
group by ShippedDate
order by ShippedDate;
GO
--Q # 3
select Country 
from Suppliers
group by Country 
having COUNT(SupplierID ) >= 2;
GO

--Q # 4 
select  Month(OrderDate) AS MonthNumber,
		COUNT(OrderID) AS OrdersDelayed
from Orders
where ShippedDate > RequiredDate
group by Month(OrderDate)
order by MonthNumber; 
GO

--Q # 5
select OrderID , SUM(Discount) AS Discount
from [Order Details]
where Discount > 0
group by OrderID
order by OrderID;
GO 

--Q # 6
select ShipCity , COUNT(OrderID) AS NumberOfOrders
from Orders
where YEAR(ShippedDate) = 1997
	  AND ShipCountry = 'USA'
group by ShipCity
order by ShipCity;
GO

--Q # 7
select  ShipCountry AS Country,
		COUNT(OrderID) AS OrdersDelayed
from Orders
where ShippedDate > RequiredDate
group by ShipCountry
order by ShipCountry;
GO

--Q # 8
SELECT 
    od.OrderID,
    SUM(od.Discount) AS Discount,
    SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS TotalPrice
FROM [Order Details] od
GROUP BY od.OrderID
HAVING SUM(od.Discount) > 0
ORDER BY od.OrderID;
GO

--Q # 9
select	ShipRegion ,
		ShipCity ,
		COUNT(OrderID) AS NumberOfOrders
from Orders
where YEAR(ShippedDate) = 1997
group by ShipRegion , ShipCity
order by ShipRegion , ShipCity;