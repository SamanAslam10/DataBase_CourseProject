USE Northwind;
GO
--Q1
---a
SELECT ProductID , ProductName , UnitPrice
FROM Products;
--Q1 b 
SELECT CONCAT(firstname , ' ' , lastname) AS FullName
FROM Employees;
--Q1 c
SELECT CompanyName , City 
FROM Customers
WHERE City ='UK' OR City = 'USA';
--Q1 d 
SELECT OrderID , OrderDate
From Orders
WHERE ShippedDate > RequiredDate;
--Q1 e 
SELECT DISTINCT country
FROM Customers;



--Q 2 
--a)  What is the key difference between the WHERE clause and the HAVING clause?
-- ANS. 
--    Where clause is used with the SELECT and the HAVING clause
--    is used with Aggregate Functions.

--b) If a mathematical expression (e.g., GPA + 0.5) is performed on a column 
-- containing a NULL value, what will be the result? Explain.
--ANS. 
-- The ans will be NULL bacause anything evaluated with the null makes it a null.

--c) What is the purpose of the ORDER BY clause? What is the default sort order?
--ANS.
--	It is used to arrange/sort the columns data in ascending or descending order
--  Default order is Ascending

--d) What is the difference between the DELETE and TRUNCATE commands?
--ANS. 
--   Delete completey removes the data and Truncate removes a part of it 


--Q3 a
SELECT O.OrderID ,O.OrderDate , C.CompanyName
FROM  Orders O 
INNER JOIN Customers C ON O.CustomerID = C.CustomerID;


--Q3 b
-- FULL OUTER JOIN is used 
SELECT C.CompanyName
FROM  Customers C 
FULL OUTER JOIN Orders O ON O.CustomerID = C.CustomerID;

--Q3 c
SELECT P.ProductName , C.CategoryName
FROM Products P 
JOIN Categories C ON P.CategoryID = C.CategoryID;


--Q4 a) Write a query to find the total number of orders in the Orders table.
SELECT COUNT(*) AS Total_Orders
FROM Orders;

--Q4 b) Find the average UnitPrice of all products in the Products table.
SELECT AVG(UnitPrice) AS Avgerage_Price 
FROM Products;

--Q4 c) Find the highest (MAX) Freight cost from the Orders table
SELECT MAX(Freight) AS Max_Freight 
FROM Orders;

--Q4 d) Write a query to count the number of employees who have a value in the ReportsTo column
--(i.e., they have a manager).
SELECT COUNT(EmployeeID) AS NO_of_Employee
FROM Employees
WHERE ReportsTo IS NOT NULL ;



--Q5  The GROUP BY and HAVING Clauses:
--Q5 a) Write a query to show the number of orders handled by each EmployeeID. Display the
--EmployeeID and the count of orders.
SELECT COUNT(O.OrderID) AS No_of_orders , E.EmployeeID
FROM Orders O
JOIN Employees E ON O.EmployeeID = E.EmployeeID
GROUP BY E.EmployeeID;

--Q5 b) Modify the query from part (a) to show only those employees who have handled more than
--50 orders.
SELECT COUNT(O.OrderID) AS No_of_orders , E.EmployeeID
FROM Orders O
JOIN Employees E ON O.EmployeeID = E.EmployeeID
GROUP BY E.EmployeeID
HAVING COUNT(O.OrderID) > 50;

--Q5 c) Write a query to list all CategoryIDs from the Products table where the average UnitPrice of
--products in that category is greater than 25.
SELECT CategoryID 
FROM Products
GROUP BY CategoryID
HAVING AVG(UnitPrice) > 25;

--Q5 d) Write a query to generate a report showing the number of orders shipped to each
--ShipCountry. Display the country name and the count of orders.
SELECT DISTINCT ShipCountry , COUNT(OrderID) AS No_of_Orders
FROM Orders
GROUP BY ShipCountry; 


--Q6 Schema and Table Creation: 
--Q6 a) Write a SQL statement to create a new database named UniversityDB.
CREATE DATABASE UniversityDBo;

--Q6 b) Write a SQL statement to create a table named Instructor with the following schema.
--Choose appropriate data types.
--• InstructorID (Integer, Primary Key)
--• FirstName (String, Not Null)
--• LastName (String, Not Null)
--• Department (String)
--• JoinDate (DateTime)

CREATE TABLE Instructor(
InstructorID INT PRIMARY KEY ,
FirstName VARCHAR(MAX) NOT NULL ,
LastName VARCHAR(MAX) NOT NULL , 
Department VARCHAR(MAX) ,
JoinDate DateTime);


--Q7  CRUD Operations:
--Q7 a) Write an INSERT statement to add a new record to the Instructor table you designed in Q6.
INSERT INTO Instructor(InstructorID , FirstName , LastName , Department , JoinDate)
VALUES 
(10 , 'Saman' , 'Aslam' , 'CS' , 10-02-2025);

--Q7 b) Write an UPDATE statement to change the Department to 'Computer Science' for an
--instructor with InstructorID 101.
UPDATE Instructor 
SET Department = 'ComputerScience'
WHERE InstructorID = 101;

--Q7 c) Write a DELETE statement to remove an instructor with the last name 'Smith'.DELETE Instructor
WHERE LastName = 'Smith';


--Q6 c) Write a statement to ALTER the Instructor table by adding a new column Email (String).
ALTER TABLE Instructor(
Email VARCHAR(MAX)
);

--Q6 d) Write a statement to DROP the Instructor table
DROP TABLE Instructor;

--Q8 Complex Query Formulation:
--Q8 a) Write a query to list the ProductName of all products that were ordered on 4th July 1997.
--(Hint: This requires joining the Orders and Order Details tables with the Products table).
SELECT p.ProductName 
FROM Products p
INNER JOIN Orders o ON  ;

--Q8 b) Write a query to find the CompanyName of all customers who have never placed an order.
--(Hint: Use a LEFT JOIN and check for NULL).
SELECT c.CompanyName
FROM Customers c 
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CompanyName
HAVING COUNT(o.OrderID) IS NULL
;

--**
--Q8 c) List the FirstName and LastName of all Employees along with the FirstName and LastName
--of the person they report to (their manager). Label the manager's columns as
--ManagerFirstName and ManagerLastName. (Hint: This is a Self Join).
SELECT e.FirstName , e.LastName
FROM Employees e
SELF JOIN Employees em ON e.ManagerID = em.ManagerID;

--Q9 Observation and Explanation: 
--Q9 a) What is the key conceptual difference between InventoryValue and PotentialValue?
-- ANS. 
--    The inverntory value calculates the total price of a product which is present in stock
--    The potential value calculated the total price of a product which is presnt in stock as 
--    well as is placed on order so it increases the total value.

--Q9 b) If the UnitsOnOrder column for a product is NULL, what will be the result of the
--PotentialValue calculation for that product? Why?
-- ANS. 
--     When the UnitsOnOrder column is NULL the Potential Value becomes equal to the Inventory Value 
--     beacuse only unitsOnOrder makes it different from Inventory Value