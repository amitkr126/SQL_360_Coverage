/* Single row functions are used to analyse the data of table, many are inbuilt in the SQL
It takes the input and then process it and gives the output 
Function can be used inside another functions*/

--String Function CONCAT

SELECT 
	FirstName,
	Country,
	CONCAT(FirstName ,' From ', Country) as NameWithCountry
FROM Sales.Customers

SELECT 
	FirstName,
	Country,
	CONCAT(FirstName ,' From ', Country) as NameWithCountry,
	LOWER(FirstName) as lowername
FROM Sales.Customers

SELECT 
	FirstName,
	Country,
	CONCAT(FirstName ,' From ', Country) as NameWithCountry,
	LOWER(FirstName) as lowerName,
	UPPER(FirstName) as upperName
FROM Sales.Customers

-- TRIM is used to remove the spaces at first or Last, Very useful for the string or varchar

-- LEN is used to calculate the charecter length of the string

SELECT 
	FirstName,
	Country,
	CONCAT(FirstName ,' From ', Country) as NameWithCountry,
	LEN(FirstName) as lengthOfFirsrName
FROM Sales.Customers;

--REPLACE is used to replace the old value with new value

SELECT 
	'1234-5678-90' as phone,
	REPLACE ('1234-5678-90', '-', ' ') as NewPhoneNumber

-- LEFT extract the number of characters from the left side
--Like retrive the first two charecters of the column


-- RIGHT extract the number of the charecters from the right side
 -- useful in situation when we need to retrieve the last two charecter of the column


 /*-- SUBSTRING is going to give us the actual string
 from the place we mention like third place or second place */

 SELECT 
	FirstName,
	SUBSTRING(TRIM(FirstName), 3, LEN(FirstName)) as Sub_FirstName
 FROM Sales.Customers

 --Mathemactical functions
 --ROUND is used to round the number to the highest or lowest based on the number like 5 is median

 --ABS is used to convert the negative number to positive number


 /* In SQL Datetime is same as Timestamp in Oracle, Postgress and SQL 
 In Database we have Date as Year-Month-Date as YYYY-MM-DD
 and Time looks like Hour:Minutes:Seconds (HH:MM:SS) */

 SELECT
  CustomerID,
 OrderID,
 CreationTime,
 '2026-02-16' as HardcodedDate
 FROM Sales.Orders

 
 SELECT
	CustomerID,
	OrderID,
	CreationTime,
 GETDATE() as TODAY
 FROM Sales.Orders


 SELECT * From Sales.Orders

 -- Date Functions are going to be very useful in reporting
 -- DATEPART(part, date) is used to get the integer values like day, month, week, hour, quarter, week
 -- DATENAME(part, date) is going to return use the String like Month Name, Weekday name of the day

 --Part exteaction , DATETRUNC(part, date)