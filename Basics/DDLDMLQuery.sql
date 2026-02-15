SELECT * FROM customers

INSERT INTO customers (
	id, first_name, country, score )
VALUES
	(6, 'Sara', 'USA', 600)


SELECT * FROM MyDatabase.dbo.persons

INSERT INTO MyDatabase.dbo.persons (id, Person_Name, Birth_Date, Phone)
	SELECT 
		id,
		first_name,
		NULL,
		0
	FROM MyDatabase.dbo.customers;


-- Before doint Delete or Update always write the where condition first, then only write what to be updated
-- Saving life line mistakes when working with Any SQL DB, Be very very careful

UPDATE MyDatabase.dbo.persons
	SET Phone = 123654987
WHERE id = 2


SELECT * FROM customers

INSERT INTO customers (
	id, first_name, country, score )
VALUES
	(7, 'Gorge', NULL, NULL),
	(8, 'John', NULL, NULL),
	(9, 'Ade', NULL, NULL)

UPDATE MyDatabase.dbo.customers
	SET country = 'UK', score = 0
WHERE score IS NULL


UPDATE MyDatabase.dbo.customers
	SET country = 'USA', score = 100
WHERE id = 7

--DELETE is very Risky, so always test your where condition with SELECT query before passing the same where query in DELETE
--Validation of data using SELECT before DELETE make life easy and peaceful
DELETE FROM MyDatabase.dbo.customers
WHERE id = 8

-- We can remove entire data from table using TRUNCATE, very rare scanario as data is importent, but in case we are moving
-- Data from one table to another table then we can consider it for temporary data retension


-- Usage of TOP(Limit) TOP is always used with limit for faster result

	SELECT 
	TOP 2
		score
	FROM customers
	ORDER BY score DESC

