CREATE DATABASE employee
USE employee
CREATE TABLE employee(EMPLOYEE_ID INT PRIMARY KEY,NAME VARCHAR(50),AGE INT);
ALTER TABLE employee ADD email VARCHAR(100);
ALTER TABLE employee RENAME COLUMN name TO STUDENT;
select*FROM employee;
ALTER TABLE employee MODIFY AGE tinyint;
SELECT*FROM employee;
ALTER TABLE employee DROP COLUMN email;
SELECT*FROM employee;
USE employee;
ALTER TABLE employee DROP COLUMN email;
SELECT*FROM employee;

RENAME
RENAME TABLE employee TO employee_details;
select*from employee;
RENAME TABLE employee
TO employee_info;
select*from employee_info;
RENAME TABLE employee_details TO employee_info;
select*from employee_info;
select*from employee_info;
truncate table employee_info;

