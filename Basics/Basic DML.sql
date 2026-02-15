CREATE TABLE persons (
	id INT NOT NULL,
	First_Name VARCHAR(50) NOT NULL,
	Last_Name VARCHAR(50) NOT NULL,
	Phone INT,
	CONSTRAINT PK_Persons PRIMARY KEY (Id)
)

SELECT * FROM persons

ALTER TABLE persons
ADD email VARCHAR(50) NOT NULL;

ALTER TABLE persons
DROP Phone;

DROP TABLE persons;

CREATE TABLE persons (
	id INT NOT NULL,
	Person_Name VARCHAR(50) NOT NULL,
	Birth_Date DATE,
	Phone INT,
	CONSTRAINT PK_Persons PRIMARY KEY (Id)
)

SELECT * FROM persons;


