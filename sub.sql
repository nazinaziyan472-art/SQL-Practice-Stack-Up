CREATE DATABASE Subquery_Practice;

USE Subquery_Practice;
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);

INSERT INTO Departments VALUES
(1, 'Computer Science'),
(2, 'Commerce'),
(3, 'Mathematics'),
(4, 'Physics'),
(5, 'English');

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    age INT,
    city VARCHAR(50),
    marks INT,
    department_id INT,
    FOREIGN KEY (department_id)
    REFERENCES Departments(department_id)
);

INSERT INTO Students VALUES
(1, 'Arun', 21, 'Kollam', 85, 1),
(2, 'Anu', 22, 'Kochi', 90, 1),
(3, 'Rahul', 20, 'Trivandrum', 75, 1),
(4, 'Priya', 23, 'Kochi', 95, 2),
(5, 'Amal', 21, 'Kollam', 65, 2),
(6, 'Sneha', 22, 'Kochi', 80, 3),
(7, 'Vishnu', 24, 'Trivandrum', 70, 3),
(8, 'Meera', 20, 'Kollam', 88, 4),
(9, 'Anjali', 21, 'Kochi', 92, 4),
(10, 'Kiran', 23, 'Trivandrum', 60, NULL);

SELECT * FROM Students;

SELECT * FROM Departments;

SELECT*from Students
where marks> (
 select avg(marks) from Students);
 
 SELECT*from Students WHERE marks=(SELECT max(marks)from Students);
 
 SELECT*from Students where  department_id=(SELECT  department_id FROM Departments 
WHERE department_name="computer science");


SELECT *
FROM Students s
WHERE marks = (
    SELECT MAX(marks)
    FROM Students
    WHERE department_id = s.department_id
);

SELECT department_name FROM Departments d
where EXISTS( SELECT 1 FROM Students s where s.department_id=d.department_id);

