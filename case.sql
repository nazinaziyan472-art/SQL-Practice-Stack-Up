CREATE DATABASE CasePractice;

USE CasePractice;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(30),
    department VARCHAR(30),
    marks INT,
    age INT
);

INSERT INTO Students VALUES
(1, 'Arun', 'CS', 95, 22),
(2, 'Priya', 'Commerce', 78, 21),
(3, 'Rahul', 'CS', 45, 23),
(4, 'Anu', 'IT', 65, 20),
(5, 'Meera', 'Commerce', 88, 22),
(6, 'Vishnu', 'IT', 35, 21),
(7, 'Sneha', 'CS', 55, 20),
(8, 'Akhil', 'Commerce', 92, 23);

SELECT*FROM Students;

SELECT name,marks,CASE when marks>=50 THEN "pass"
ELSE "fail"
end as result 
FROM Students;

SELECT name,age, case when age>21 then "senior"
else "junior"
end as result
FROM Students;

SELECT name,marks, CASE 
when marks>= 90 Then "A"
when marks>= 75 Then "B"
when marks>= 60 Then "C"
ELSE "D"
END as result 
FROM Students;

SELECT name,marks,
CASE
WHEN marks>=50 Then "pass"
ELSE "fail"
END as result
from Students
ORDER BY marks DESC;


SELECT name,department,
CASE 
when department="CS" then 50000
when department="IT" then 45000
when department="commerce" Then 30000
ELSE 0
END AS fee
FROM Students;


SELECT case when marks>=50 then "pass"
ELSE "fail"
end as result,
count(*) as total_students
from Students
GROUP BY result;


SELECT department,count(*) as total_students,
case when count(*)>2 then "large department"
else "small department"
end as category
FROM Students
GROUP BY department;

SELECT name,marks,
case when marks BETWEEN 75 AND 90 then "good"
else "normal"
end as performance 
from Students;

SELECT department,
sum(case
when marks>=50 then 1
else 0
end) as passed_students,

sum(case
when marks<50 then 1
else 0
end) as failed_students

from Students
GROUP BY department;


SELECT department,
avg(marks) as average_marks,
case
when avg(marks)>80 then "excellent department"
when avg(marks)>60 then "good department"
else "needs improvement"
end as category
from Students
GROUP BY department;






