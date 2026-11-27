USE Join_Practice;
SELECT
Departments.dept_name,
count(Students.student_id) as total_students
FROM  Students
right join Departments
on Students.dept_id=Departments.dept_id
GROUP BY  Departments.dept_id,Departments.dept_name;

SELECT
Departments.dept_name,Students.student_name
FROM Students
right join Departments
on Students.dept_id=Departments.dept_id
ORDER BY Students.student_name DESC;

SELECT
Departments.dept_name,Students.student_name,Students.city
from students
right join Departments
on Students.dept_id=Departments.dept_id
where Students.city="kochi";

SELECT
Departments.dept_name,
count(Students.student_id) as total_students
from Students
right join Departments
on Students.dept_id=Departments.dept_id
GROUP BY
Departments.dept_id,Departments.dept_name;


SELECT
Departments.dept_name,
count(Students.student_id) as total_students
from Students
right join Departments
on Students.dept_id=Departments.dept_id
group by Departments.dept_name,Departments.dept_id
HAVING count(Students.student_id)>2;
