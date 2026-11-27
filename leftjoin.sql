USE Join_Practice;
SELECT
Departments.dept_name,Students.student_name
FROM Departments
LEFT JOIN Students
on Departments.dept_id=Students.dept_id;


SELECT
Students.student_name,Departments.dept_name
FROM Students
LEFT JOIN Departments
on Students.dept_id=Departments.dept_id;


SELECT
Departments.dept_id,Departments.dept_name,Students.student_id
from Departments
left join Students
on Departments.dept_id=Students.dept_id;

SELECT*from Students;
SELECT*from Departments;

SELECT
Departments.dept_name,
count(Students.student_id)as total_student
from Departments
left join Students
on Departments.dept_id=Students.dept_id
GROUP BY Departments.dept_id,Departments.dept_name;

SELECT
Departments.dept_id,Departments.dept_name
From Departments
left join Students
on Departments.dept_id=Students.dept_id
where Students.student_id is NULL;


SELECT
Students.student_name,Students.city,Departments.dept_name
FROM Students
left join Departments
on Students.dept_id=Departments.dept_id
where Students.city="kollam";


SELECT
Departments.dept_name,Students.student_name
FROM Departments
left join Students
on Departments.dept_id=Students.dept_id
ORDER BY Departments.dept_name ASC;

SELECT
Departments.dept_name,
COUNT(Students.student_id) as total_student
from Departments
left join Students
on Departments.dept_id=Students.dept_id
GROUP BY Departments.dept_id,Departments.dept_name
HAVING count(Students.student_id)>1;

SELECT
Departments.dept_id,Departments.dept_name,Students.student_id,Students.student_name,Students.city
from Departments
left join Students
on Departments.dept_id=Students.dept_id
ORDER BY Students.student_name DESC;


SELECT
Departments.dept_name,Students.student_name,Students.city,
count(Students.student_id) as total_student
from Departments
left join students
on Departments.dept_id=Students.dept_id
GROUP BY Departments.dept_id,Departments.dept_name,Students.student_name,Students.city;

SELECT
Departments.dept_id,Departments.dept_name
FROM Departments
left join Students
on Departments.dept_id=Students.dept_id
WHERE Students.student_id is not null;

SELECT
Departments.dept_id,Departments.dept_name
FROM Departments
left join Students
on Departments.dept_id=Students.dept_id
WHERE Students.student_id is null;

SELECT
    Departments.dept_name,
    COUNT(Students.student_id) AS total_students
FROM Departments
LEFT JOIN Students
ON Departments.dept_id = Students.dept_id
GROUP BY
    Departments.dept_id,
    Departments.dept_name
ORDER BY total_students DESC;






