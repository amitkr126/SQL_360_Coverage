SELECT * FROM 
	MYDatabase.dbo.customers
--SELECT QUERIES
Select * from orders

select 
first_name, 
country, 
score 
from customers

-- SELECT QUERIES WITH FILTER as WHERE

select *
from customers
where score > 500

SELECT * 
FROM customers
WHERE score != 0


SELECT *
FROM customers
WHERE country = 'Germany'


SELECT 
	first_name,
	country
FROM customers
WHERE country = 'Germany'

-- Query to Sort the Data
SELECT *
FROM customers
ORDER BY score ASC

SELECT *
FROM customers
ORDER BY score DESC

SELECT TOP(2) *
FROM customers
ORDER BY score ASC

SELECT TOP(2) *
FROM customers
ORDER BY score DESC

SELECT *
FROM customers
ORDER BY country ASC,  score DESC

SELECT *
FROM customers
ORDER BY country DESC,  score ASC

-- GROUPBY aggregates a column by another ccolumn

SELECT 
	country,
	SUM(score) as Total_Score
FROM customers
GROUP BY country


SELECT 
	country,
	SUM(score) as Total_Score,
	COUNT(id) AS total_customers
FROM customers
GROUP BY country


-- HAVING after GROUPBY aggregates a column by another ccolumn
SELECT 
	country,
	SUM(score) as Total_Score
FROM customers
GROUP BY country
HAVING SUM(score) > 800

SELECT 
	country,
	AVG(score) as Avergae_Score
FROM customers
WHERE score != 0
GROUP BY country
HAVING AVG(score) > 430

-- Usage of DISTINCT

SELECT 
	DISTINCT country
FROM customers


SELECT 
	*
FROM customers
WHERE country IN ('USA', 'Germany')

SELECT 
	*
FROM customers
WHERE country NOT IN ('USA', 'Germany')


-- LIKE operator is used to build search based on pattern of column value

SELECT 
	*
FROM customers
WHERE country LIKE ('G%')

SELECT 
	*
FROM customers
WHERE first_name LIKE ('M%')

SELECT 
	*
FROM customers
WHERE first_name LIKE ('%in')


SELECT 
	*
FROM customers
WHERE first_name LIKE ('%r%')

