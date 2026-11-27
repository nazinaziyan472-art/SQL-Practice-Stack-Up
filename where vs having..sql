CREATE DATABASE SQL_Practice;
USE SQL_Practice;
CREATE TABLE Students (StudentID INT PRIMARY KEY,Name VARCHAR(50),Age INT,City VARCHAR(50),Department VARCHAR(20),Marks INT);
INSERT INTO Students VALUES
(1, 'Arun', 21, 'Kochi', 'CS', 85),
(2, 'Priya', 22, 'Chennai', 'IT', 90),
(3, 'Rahul', 20, 'Kochi', 'CS', 75),
(4, 'Anu', 23, 'Bangalore', 'IT', 95),
(5, 'Vishnu', 21, 'Chennai', 'CS', 60),
(6, 'Meera', 24, 'Kochi', 'EC', 88),
(7, 'Akhil', 22, 'Bangalore', 'CS', 70),
(8, 'Sneha', 20, 'Chennai', 'EC', 80),
(9, 'Nikhil', 25, 'Kochi', 'IT', 55),
(10, 'Diya', 23, 'Bangalore', 'EC', 92);
SELECT * FROM Students;
SELECT department,count(*)as total_students from students GROUP BY department HAVING COUNT(*)>3;
SELECT department,count(*)as total_students from students GROUP BY department;
SELECT department,count(*)as total_students from students GROUP BY department HAVING COUNT(*)=3;
SELECT city,count(*) as total from students GROUP BY city  HAVING count(*)>2;
SELECT department, avg(marks) as avg_marks from students GROUP BY department HAVING avg(marks)>70;
SELECT department,max(marks) as max_marks from students GROUP BY department HAVING max(marks)>90;
select department,min(marks) as min_marks from students GROUP BY department HAVING min(marks)<65;
SELECT department,sum(marks)as sum_marks from students GROUP BY department HAVING sum(marks)>200;
SELECT department,avg(age) as avg_age from students GROUP BY department HAVING avg(age)>21;
select department,count(*) as students_count , avg(marks) as avg_marks from students GROUP BY department HAVING count(*)>2 and avg(marks)>70
select city,count(*) as city_count,sum(marks) as sum_marks from students group by city having count(*)>2 and sum(marks)>200;
SELECT department,count(*) as students_count from students GROUP BY department HAVING count(*) BETWEEN 2 and 4
select avg(marks) as avg_marks from students where department='cs';
SELECT department,max(marks) as max_marks from students GROUP BY department having max(marks)<90;
select department,count(*) as total_students from students GROUP BY department having count(*)>=3;
