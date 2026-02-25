CREATE DATABASE Pulvera_Lab2;
USE Pulvera_Lab2;

CREATE TABLE tblStudent (
    studentNumber INT(11) AUTO_INCREMENT PRIMARY KEY,
    firstName VARCHAR(100),
    lastName VARCHAR(100) NOT NULL,
    middleName VARCHAR(100),
    birthdate VARCHAR(20),
    citizenship VARCHAR(50) COMMENT "Example: Filipino, Nigerian, Korean", 
    gender VARCHAR(100) COMMENT "Male or Female"
);

SHOW FULL COLUMNS FROM tblStudent;

INSERT INTO tblStudent (studentNumber, firstName, lastName, middleName, birthdate, citizenship, gender)
VALUES 
	(202014912, 'STEVEN', 'ESPEDIDO', 'ROSALDO', '2000-01-01', 'FILIPINO', 'MALE'),
	(202014165, 'NINA KLARISSE', 'ULANGKAY A', 'AMBROSIO', '2000-01-02', 'FILIPINO', 'FEMALE'),
	(202011535, 'ADRIAN', 'CARRANZA', 'RUBIA', '2000-01-03', 'FILIPINO', 'MALE'),
	(202011818, 'JEAN', 'DACLES', 'RICO', '2000-01-04', 'FILIPINO', 'FEMALE'),
	(202012336, 'GILLIAN KYLE', 'CATAHAN', 'DIMAALA', '2000-01-05', 'FILIPINO', 'MALE');

ALTER TABLE tblStudent CHANGE gender sex VARCHAR(6);
ALTER TABLE tblStudent MODIFY birthdate DATE;
ALTER TABLE tblStudent MODIFY citizenship VARCHAR(20);

ALTER TABLE tblStudent ADD age INT(3) AFTER birthdate;

ALTER TABLE tblStudent RENAME TO studentinfo;

SELECT 
	UCASE(firstName), 
    UCASE(lastName), 
    UCASE(middleName) 
FROM studentinfo;

SELECT 
	studentNumber, firstName, lastName, middleName, birthdate, age, 
	REPLACE(citizenship, 'FILIPINO', 'Pinoy') AS Citizenship 
FROM studentinfo;

SELECT 
	studentNumber, CONCAT(firstName, ' ', middleName, ' ', lastName) AS "FULL NAME" 
FROM studentinfo;

SELECT 
	REPEAT(lastName, 5) 
FROM studentinfo;

SELECT 
	AVG(age) 
FROM studentinfo;

SELECT 
	studentNumber, firstName, lastName, middleName,
	DATE_FORMAT(birthdate, '%W, %M %e, %Y') AS "Formatted Birthdate" 
FROM studentinfo;

SELECT 
	sex, 
    COUNT(*) AS Total 
FROM studentinfo GROUP BY sex;

SELECT * FROM studentinfo ORDER BY lastName ASC;
