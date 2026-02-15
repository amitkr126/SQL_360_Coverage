-- We use join for Data enrichment and to get broader information
SELECT * 
FROM customers;

SELECT * 
FROM orders;

--Inner Join  - Returns only the matching rows from Both the table if we have two table as example

SELECT top 1 *
FROM customers as custA
JOIN customers as custB
on custA.id = custB.id;



SELECT *
FROM customers
INNER JOIN orders 
on id = customer_id;


SELECT
	id,
	first_name,
	order_id,
	sales
FROM customers
INNER JOIN orders 
on id = customer_id;

-- Best Practice
SELECT
	customers.id,
	customers.first_name,
	orders.order_id,
	orders.sales
FROM customers
INNER JOIN orders 
on id = customer_id;

-- Best Practice simplified
SELECT
	C.id,
	C.first_name,
	O.order_id,
	O.sales
FROM customers AS C
INNER JOIN orders AS O 
on id = customer_id;


SELECT
	C.id,
	C.first_name,
	O.order_id,
	O.sales
FROM customers AS C
INNER JOIN orders AS O 
on id = customer_id
Where C.id <= 2;


-- LEFT JOIN is used to get all the rows from Left table and
--if there are value against those in right table then those else it will be marked as null

/* RIGHT JOIN is used to get all the rows from RIGHT table and
if there are value against those in LEFT table then those else it will be marked as null */

SELECT
	customers.id,
	customers.first_name,
	orders.order_id,
	orders.sales
FROM customers
LEFT JOIN orders 
on id = customer_id;

SELECT
	customers.id,
	customers.first_name,
	orders.order_id,
	orders.sales
FROM customers
RIGHT JOIN orders 
on id = customer_id;


SELECT
	customers.id,
	customers.first_name,
	orders.order_id,
	orders.sales
FROM customers
FULL JOIN orders 
on id = customer_id;


SELECT
	C.id,
	C.first_name,
	O.order_id,
	O.sales
FROM customers AS C
INNER JOIN orders AS O 
on id = customer_id
Where O.order_id is NOT NULL;



SELECT
	C.*,
	O.*
FROM customers AS C
INNER JOIN orders AS O 
on id = customer_id
Where O.order_id is NOT NULL;


SELECT O.customer_id,  *
FROM customers AS C
INNER JOIN orders AS O 
on id = customer_id
Where O.order_id is NOT NULL;


-- CROSS JOIN , THis has no on condition as it will generate all the possible combination

SELECT *
FROM customers AS C
CROSS JOIN orders AS O;

--SELF JOIN
SELECT 
	TOP 3
		C1.first_name,
		C1.score
FROM customers as C1
FULL JOIN customers as C2
ON C1.id = C2.id
ORDER BY C1.score DESC;