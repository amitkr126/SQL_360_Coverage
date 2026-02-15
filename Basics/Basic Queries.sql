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

-- Usage of TOP(Limit) TOP is always used with limit for faster result
SELECT 
TOP 2
	country
FROM customers