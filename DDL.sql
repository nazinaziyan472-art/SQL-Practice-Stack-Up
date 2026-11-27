CREATE DATABASE company; 
USE company;
CREATE TABLE company(company_id int primary key,name varchar(50),age int);
SELECT*FROM company;
INSERT INTO company values(1,'Niya',22);
SELECT*FROM company;
INSERT INTO company values
(2,'naziya',21),
(3,'farhana',22);
SELECT*FROM company;
INSERT INTO company values
(4,'aaliya',23);
SELECT*FROM company;
ALTER TABLE company ADD city varchar(50);
SELECT*FROM company;
INSERT INTO company values(1,'Niya',22,'kollam');
SELECT*FROM company;
UPDATE company
SET city='kollam'
WHERE student_id=1;
DESC company;
UPDATE company
SET city='kollam'
WHERE company_id=1;
SELECT*FROM company;
UPDATE company
SET city='kottiya'
WHERE company_id=2;
SELECT*FROM company;
UPDATE company
SET city=CASE
WHEN company_id=3 THEN 'TVM'
WHEN company_id=4 THEN 'KOZHIKODE'
END
WHERE company_id IN(3,4);
SELECT*FROM company
DELETE FROM company WHERE company_id=1;
SELECT*FROM company
DELETE FROM company WHERE age<18;
SELECT*FROM company




