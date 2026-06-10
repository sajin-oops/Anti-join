
CREATE TABLE Person(
personId INT PRIMARY KEY,
lastName VARCHAR(40),
firstName VARCHAR(40)
);

CREATE TABLE Address(
addressId INT PRIMARY KEY,
personId INT,
city VARCHAR(50),
state VARCHAR(60)
);

INSERT INTO Person VALUES
(1,'Sajin','Ak'),
(2,'Cloud','God');

INSERT INTO Address VALUES
(1,1,'NULL','NULL'),
(2,2,'Chennai','Tamil Nadu');
  

SELECT * FROM Person;
SELECT * FROM Address;


SELECT p.firstName,p.lastName,a.city,a.state FROM Person p
INNER JOIN Address a ON p.personId = a.personId;


INSERT INTO Person VALUES
(3,'Runn','Neo')


--Anti join    

SELECT p.* FROM Person p
LEFT JOIN Address a
ON p.personid = a.personid
WHERE a.personid IS NULL;