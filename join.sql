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