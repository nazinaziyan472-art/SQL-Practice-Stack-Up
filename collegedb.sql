CREATE DATABASE college_db;
USE college_db;
CREATE table college_students(student_id int PRIMARY KEY,name VARCHAR(50),age int,gender VARCHAR(10),department VARCHAR(50),marks INT,city VARCHAR(50));
INSERT INTO college_students values(1,'Arun',21,'Male','CS',85,'Chenni'),
(2,'Priya',	22	,'Female','Commerce',90,'Kochi'),
(3,'Rahul',20,'Male','CS',65,'Bangalore'),
(4,'Anu',21,'Female','IT',78,'Chennai'),
(5,'Kiran',23,'Male','Commerce',55,'Mumbai'),
(6,'Meera',20,'Female','IT',95,'Kochi'),
(7,'Vijay',22,'Male','CS',72,'Hyderabad'),
(8,'Divya',21,'Female','Commerce',88,'Bangalore');
USE college_db;
DESC  clg_students;
SHOW COLUMNS FROM clg_students;
SELECT DATABASE();

CREATE TABLE teacher(teacher_id INT,teacher_name VARCHAR(50),subject VARCHAR(50),salary INT);
SHOW TABLES;
DESC  college_students;

CREATE TABLE courses(course_id INT,course_name VARCHAR(50),duration int);
drop  TABLE courses;

INSERT INTO college_students VALUES (9, 'Sanjay', 22, 'Male', 'IT', 80, 'Kochi');
SELECT*from college_students;
INSERT INTO college_students VALUES (10, 'Faizal', 24, 'Male', 'cs', 88, 'tvm');
INSERT INTO college_students VALUES (11, 'naziya', 22, 'female', 'cs', 89, 'kollam'),
(12,'farhana',22,'female','IT',88,'kollam');
SELECT*from college_students;
INSERT INTO college_students(Student_id, Name, Age)VALUES(13, 'Neha', 21);
SELECT*from college_students;
INSERT INTO college_students VALUES (14, 'Akhil', 22, 'Male', 'Data Science', 90, 'Kochi');
INSERT INTO college_students VALUES(15,'Abinav',21,'male','Data Analytics',95,NULL);
SELECT*from college_students;
INSERT INTO college_students VALUES (16, 'Sneha', 22, 'Female', 'CS', 100, 'Chennai');
SELECT*from college_students;

CREATE TABLE teacher(teacher_id INT,teacher_name VARCHAR(50),subject VARCHAR(50),salary INT);
INSERT INTO teacher VALUES (1, 'Anand', 'Computer Science', 35000);

#select
SELECT*from college_students;
SELECT name,department from college_students;
SELECT student_id,department,marks from college_students;
SELECT * FROM college_students
WHERE City = 'Chennai';
SELECT * FROM college_students
WHERE department = 'CS';
SELECT * FROM college_students
where marks>80;
SELECT * FROM college_students
WHERE age<22;
SELECT * FROM college_students
WHERE gender = 'Female';
SELECT * FROM college_students
where marks=90;
SELECT * FROM college_students
WHERE City != 'Chennai';
USE college_db;
SELECT * FROM college_students
where marks>70 AND age=21;
SELECT * FROM college_students
where City='chennai' OR City='kochi';
SELECT * FROM college_students
WHERE City != 'Bangalore';
SELECT * FROM college_students
where marks BETWEEN 60 AND 90;
SELECT * FROM college_students
where department='cs'OR  department='it'OR  department='commerce';
SELECT * FROM college_students
WHERE name like'A%';
SELECT * FROM college_students
WHERE name like'%A';
SELECT * FROM college_students
WHERE name like'%i%';
SELECT * FROM college_students
WHERE City = 'NULL';
SELECT * FROM college_students
WHERE City != 'NULL';


#alter
ALTER TABLE college_students
ADD COLUMN email varchar(100);
SELECT*from college_students;
ALTER TABLE college_students
ADD COLUMN phonenumber int ;
SELECT*from college_students;
ALTER TABLE college_students
modify email varchar(100);
SELECT*from college_students;
ALTER TABLE college_students
RENAME column phonenumber TO mobilenumber;
ALTER TABLE college_students
drop COLUMN email;
ALTER TABLE college_students
ADD COLUMN joiningdate int ;
SELECT*from college_students;
ALTER TABLE college_students
modify marks int;
SELECT*from college_students;

#update
update college_students
set marks=95
where name='arun';
SELECT*from college_students;

update college_students
set city='chennai'
where name='priya';
SELECT*from college_students;

update college_students
set department='it'
where name='rahul';
SELECT*from college_students;

update college_students
set marks=marks+5;
SELECT*from college_students;

update college_students
set city='hyderabad'
where city='bangalore';
SELECT*from college_students;

update college_students
set age=24
where student_id=5;
SELECT*from college_students;

update college_students
set department='datascience'
where gender='female';
SELECT*from college_students;

update college_students
set marks=100
where marks>90;
SELECT*from college_students;


update college_students
set department='commerce'
where marks<60;
SELECT*from college_students;


update college_students
set name='vijay'
where city='mumbai';
SELECT*from college_students;

DESC collagedb;
show tables;
update teacher
set salary=salary*1.10;
SELECT*from teacher;

update college_students
set city='chennai'
where city=NULL;

USE college_db;
update college_students
set marks=90
where department='cs';
SELECT*from college_students;

update college_students
set name='Divya.s'
where student_id=8;
SELECT*from college_students;

update college_students
set city='chennai',
department='cs'
where student_id=5;
SELECT*from college_students;

update college_students
set marks=marks+10
where marks<70;
SELECT*from college_students;

update teacher
set salary=salary*1.15
where salary<30000;
select*from teacher;

update college_students
set department='it'
where marks between 70 and 80;
SELECT*from college_students;


update college_students
set city='chennai'
where age>21;
SELECT*from college_students;

update college_students
set marks=100
where marks=(select max(marks)from(SELECT marks from college_students)as temp);
SELECT*from college_students;

update college_students
set department='data analytics'
where name like'p%';
SELECT*from college_students;


update college_students
set marks=marks+5
where gender ='female'
and city='kochi';
SELECT*from college_students;

update college_students
set city='bangalore'
where department='cs'
or department='it';
SELECT*from college_students;

update college_students
set department='advanced cs'
where marks>85
and age<22;
SELECT*from college_students;

update college_students
set department='it',
city='chennai',
marks=marks+5
where student_id=3;
SELECT*from college_students;
USE college_db;




































