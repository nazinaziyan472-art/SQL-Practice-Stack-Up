CREATE DATABASE EmployeeDB;

USE EmployeeDB;

CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50),
    location VARCHAR(50),
    budget DECIMAL(12,2)
);

INSERT INTO Departments VALUES
(1, 'IT', 'Bangalore', 5000000),
(2, 'HR', 'Chennai', 2500000),
(3, 'Finance', 'Kochi', 4000000),
(4, 'Sales', 'Bangalore', 3500000),
(5, 'Marketing', 'Chennai', 3000000),
(6, 'Operations', 'Trivandrum', 2000000);

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    salary DECIMAL(10,2),
    hire_date DATE,
    job_role VARCHAR(50),
    manager_id INT,
    department_id INT,
    FOREIGN KEY (department_id)
    REFERENCES Departments(department_id)
);


INSERT INTO Employees VALUES
(1, 'Arun', 45000, '2020-01-15', 'Developer', NULL, 1),
(2, 'Priya', 55000, '2021-03-10', 'HR Executive', NULL, 2),
(3, 'Rahul', 65000, '2019-06-20', 'Developer', 1, 1),
(4, 'Anu', 35000, '2022-07-12', 'Accountant', NULL, 3),
(5, 'Vishnu', 75000, '2018-04-05', 'Manager', NULL, 1),
(6, 'Sneha', 40000, '2021-09-18', 'Sales Executive', NULL, 4),
(7, 'Kiran', 30000, '2023-02-25', 'HR Executive', 2, 2),
(8, 'Meera', 60000, '2020-11-30', 'Accountant', 4, 3),
(9, 'Ajay', 50000, '2022-01-08', 'Sales Executive', 6, 4),
(10, 'Divya', 70000, '2019-08-14', 'Marketing Executive', NULL, 5),
(11, 'Nikhil', 25000, '2023-05-19', 'Developer', 1, 1),
(12, 'Lakshmi', 48000, '2021-12-22', 'Marketing Executive', 10, 5),
(13, 'Sanjay', 38000, '2022-06-16', 'Operations Executive', NULL, 6),
(14, 'Akhil', 52000, '2020-05-11', 'Developer', 5, 1),
(15, 'Neha', 42000, '2023-08-09', 'HR Executive', 2, 2);

SELECT * FROM Departments;
SELECT * FROM Employees;

SELECT*from Employees where salary>(SELECT avg(salary)from Employees);

SELECT*FROM Employees where salary=(SELECT max(salary) FROM Employees);

SELECT*FROM  Employees where salary<(SELECT min(salary)from Employees
 where department_id=(SELECT department_id FROM Departments WHERE department_name="IT"));

SELECT*FROM Employees where salary>(SELECT salary from Employees where employee_name="Arun");

SELECT*FROM Employees where salary=(SELECT salary from Employees where employee_name="priya");

SELECT*from Employees WHERE hire_date>(SELECT min(hire_date) FROM Employees);

SELECT*from Employees WHERE hire_date<(SELECT MAX(hire_date) FROM Employees);

SELECT*from Employees where department_id=(SELECT department_id FROM Departments 
WHERE department_name="finance");

SELECT*from Employees where salary=(SELECT avg(salary) from Employees
where department_id=(SELECT department_id FROM Departments WHERE department_name="HR"));

SELECT*from Departments where budget=(SELECT max(budget) FROM Departments );

SELECT*from Employees where department_id IN (SELECT department_id FROM Departments 
where location IN ('Bangalore','Chennai'));

SELECT*from Employees where department_id NOT IN(SELECT department_id from Departments where 
department_name IN('IT','HR'));

SELECT*from Employees where salary>ANY(SELECT salary FROM Employees where department_id=2);

SELECT*from Employees where salary>ALL(SELECT salary from Employees  where department_id=2);

SELECT*from Employees where salary<ANY(SELECT salary from Employees where department_id=1);

SELECT*FROM Departments where department_id IN(SELECT department_id from Employees);

SELECT* from Departments where department_id NOT IN(SELECT department_id FROM Employees);

SELECT*from Employees  where department_id IN(SELECT department_id FROM Departments
 where budget>3000000); 
 
SELECT*from Employees e where salary>(SELECT avg(salary) from Employees
WHERE department_id=e.department_id);

SELECT*from Employees e where salary<(SELECT avg(salary) from Employees
WHERE department_id=e.department_id);

SELECT*from Employees e where salary=(SELECT MAX(salary) from Employees
WHERE department_id=e.department_id);

SELECT*from Employees e where salary=(SELECT MIN(salary) from Employees
WHERE department_id=e.department_id);

SELECT*from Employees e where salary>(SELECT salary from Employees m
WHERE m.employee_id=e.manager_id);

SELECT*from Employees e where salary<(SELECT salary from Employees m
WHERE m.employee_id=e.manager_id);

SELECT*from Employees e where salary IN(SELECT salary from Employees 
WHERE department_id=e.department_id);

SELECT department_id,count(*) as total_employees FROM Employees
GROUP BY department_id having count(*)>2;

SELECT*from Employees e where hire_date<(SELECT avg(hire_date)from Employees 
where department_id=e.department_id);

SELECT*from Employees e where salary<(SELECT avg(salary) from Employees where  job_role=e.job_role);

