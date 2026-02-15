/* UNION will have to have same order of select column in both table, 
same data types, can have AS at First place only, will remove duplicates
from table and give unique records from both table */

SELECT 
	 FirstName,
	 LastName
FROM Sales.Customers
UNION
SELECT 
	FirstName,
	LastName
FROM Sales.Employees

/* UNION ALL will have to have same order of select column in both table, 
same data types, can have AS at First place only, will give duplicates
from table and give all records from both table, it is fastest */


SELECT 
	 FirstName,
	 LastName
FROM Sales.Customers
UNION ALL
SELECT 
	FirstName,
	LastName
FROM Sales.Employees

/* EXCEPT will returns all distinct rows from the first query that 
are not found in the second query ,we need to take care of the final query
EXCEPT is also MINUS in some of the Databases */

SELECT 
	 FirstName,
	 LastName
FROM Sales.Customers
EXCEPT
SELECT 
	FirstName,
	LastName
FROM Sales.Employees

-- Reversing it

SELECT 
	 FirstName,
	 LastName
FROM Sales.Employees
EXCEPT
SELECT 
	FirstName,
	LastName
FROM Sales.Customers


/*INTERSECT is going to return me the common values from two tables,
It doesnt matter which table is first   */

SELECT 
	 FirstName,
	 LastName
FROM Sales.Employees
INTERSECT
SELECT 
	FirstName,
	LastName
FROM Sales.Customers

/* In SQL it is a normal practice to keep the data in multiple places so that the 
Fetch query can be optimized and we can have better performance of the query*/

/* Best practices is to never use the strick (*) when writing the query, For final production
always give the complete column name */

SELECT 
    'Order' AS SourceTable ,
	 [OrderID]
      ,[ProductID]
      ,[CustomerID]
      ,[SalesPersonID]
      ,[OrderDate]
      ,[ShipDate]
      ,[OrderStatus]
      ,[ShipAddress]
      ,[BillAddress]
      ,[Quantity]
      ,[Sales]
      ,[CreationTime]
FROM Sales.Orders
UNION
SELECT 
    'OrderArchieve' AS SourceTable ,
	 [OrderID]
      ,[ProductID]
      ,[CustomerID]
      ,[SalesPersonID]
      ,[OrderDate]
      ,[ShipDate]
      ,[OrderStatus]
      ,[ShipAddress]
      ,[BillAddress]
      ,[Quantity]
      ,[Sales]
      ,[CreationTime]
FROM Sales.OrdersArchive
ORDER BY OrderID

/* One of the best use case for EXCEPT oprtor is to find out the difference between the two table
Created in two different Databases if both the tables are same, 
Also we can check the data completeness*/