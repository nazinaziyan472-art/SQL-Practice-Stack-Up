USE Join_Practice;
SELECT
Students.student_name,Departments.dept_name
from Students
left join Departments
on Students.dept_id=Departments.dept_id

UNION

SELECT
Students.student_name,Departments.dept_name
from Students
RIGHT join Departments
on Students.dept_id=Departments.dept_id;


SELECT
Students.student_name,Students.dept_id,Departments.dept_name
from Students
left join Departments
on Students.dept_id=Departments.dept_id

UNION

SELECT
Students.student_name,Students.dept_id,Departments.dept_name
from Students
RIGHT join  Departments
on Students.dept_id=Departments.dept_id

