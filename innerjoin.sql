CREATE DATABASE Join_Practice;
USE Join_Practice;
CREATE TABLE Departments (dept_id INT PRIMARY KEY,dept_name VARCHAR(50));
CREATE TABLE Students (student_id INT PRIMARY KEY,student_name VARCHAR(50),city VARCHAR(50),
dept_id INT,FOREIGN KEY (dept_id)REFERENCES Departments(dept_id));
INSERT INTO Departments VALUES
(1, 'Computer Science'),
(2, 'Commerce'),
(3, 'Mathematics'),
(4, 'Physics'),
(5, 'English'),
(6, 'Chemistry');
SELECT*FROM Departments;
INSERT INTO Students VALUES
(101, 'Anu', 'Kollam', 1),
(102, 'Rahul', 'Kochi', 1),
(103, 'Meera', 'Trivandrum', 2),
(104, 'Arjun', 'Kollam', 3),
(105, 'Diya', 'Kochi', 4),
(106, 'Nikhil', 'Alappuzha', 1),
(107, 'Sneha', 'Trivandrum', NULL),
(108, 'Akhil', 'Kochi', 2);

SELECT * FROM Departments;
SELECT * FROM Students;

#inner join
SELECT
Students.student_name,Departments.dept_name
FROM Students
INNER JOIN Departments
ON Students.dept_id = Departments.dept_id;

SELECT
Students.student_name,Students.city,Departments.dept_name
FROM Students
INNER JOIN Departments
ON Students.dept_id=Departments.dept_id;

SELECT 
Students.student_name,Departments.dept_name
FROM Students
INNER JOIN Departments
on Students.dept_id=Departments.dept_id
WHERE Departments.dept_name="Computer Science";


SELECT
Students.student_name,Departments.dept_name
FROM Students
INNER JOIN Departments
on Students.dept_id=Departments.dept_id
where Departments.dept_name="Commerce";


SELECT
Students.student_name,Students.student_id,Departments.dept_id
FROM Students
INNER JOIN Departments
on Students.dept_id=Departments.dept_id;

SELECT
Students.student_name,students.city,Departments.dept_name
FROM Students
INNER JOIN Departments
on Students.dept_id=Departments.dept_id
where city="kollam";

SELECT
Students.student_name,Departments.dept_name
FROM Students
INNER JOIN Departments
on Students.dept_id=Departments.dept_id
where dept_name="Mathematics";


SELECT 
Students.student_name,Departments.dept_name
FROM Students
INNER JOIN Departments
on Students.dept_id=Departments.dept_id
ORDER BY Students.student_name ASC;


SELECT
Students.student_name,Departments.dept_name
FROM Students
INNER join Departments
ON Students.dept_id=Departments.dept_id
ORDER BY Students.student_name DESC;

SELECT
Students.student_name,Students.city
FROM Students
INNER join Departments
on Students.dept_id=Departments.dept_id
WHERE Departments.dept_name="commerce";


SELECT 
Students.student_name,Departments.dept_name
FROM Students
INNER JOIN Departments
on Students.dept_id=Departments.dept_id
where Students.student_name LIKE"A%";

SELECT
Students.student_name,Departments.dept_name
FROM Students
INNER JOIN Departments
on Students.dept_id=Departments.dept_id
where dept_name IN("computer science","commerce");


SELECT
Departments.dept_name,
COUNT(students.student_id) as total_students
FROM Students
inner join Departments
on students.dept_id=Departments.dept_id
GROUP BY Departments.dept_id,Departments.dept_name;





