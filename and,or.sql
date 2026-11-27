USE college_db;
SELECT*from college_students;
select name,age from college_students where age>21;
select name from college_students where age=21;
USE college_db;
SELECT name, department from college_students where department in ('cs' OR 'commerce') ;
select name,city from college_students where city in('kochi','kollam','chennai');
SELECT*from college_students where city in('kochi','kollam','chennai');
select*from college_students where student_id in(1,4,7);
SELECT*from college_students where mobilenumber=NULL;
alter TABLE college_students modify mobilenumber VARCHAR(10);
UPDATE college_students
set mobilenumber=CASE
 when student_id=1 then '7545678365'
 when student_id=2 then '9067584388'
 when student_id=3 then '9999678097'
 when student_id=4 then '6545643215'
 when student_id=5 then '8129456709'
 end
 where student_id in(1,2,3,4,5);
SELECT*from college_students;
alter TABLE college_students modify mobilenumber VARCHAR(10);
update college_students
set mobilenumber=CASE
when student_id=11 then '7559079852'
when student_id=14 then '8714362436'
when student_id=16 then '8136885787'
end
where student_id in(11,14,16);
SELECT*from college_students;
SELECT*from college_students where mobilenumber is NULL;
SELECT*from college_students where mobilenumber is NOT NULL;
select name,coalesce(mobilenumber,"N/A") as mobilenumber from college_students;
update college_students
set joiningdate=CASE
when student_id=1 then '2026-07-08'
when student_id=6 then '2026-04-04'
when student_id=9 then '2026-11-11'
end
where student_id in(1,6,9);
DESC college_students;
alter TABLE college_students modify joiningdate DATE;
SELECT*from college_students;
update college_students
set joiningdate=CASE
when student_id=1 then '2026-07-08'
when student_id=6 then '2026-04-04'
when student_id=9 then '2026-11-11'
end
where student_id in(1,6,9);
SELECT*from college_students;
select name,coalesce(joiningdate,"N/A")as joiningdate from college_students;