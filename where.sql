create database student4;
use student4;
create table student4(id int primary key,name varchar(50),age int);
select*from student4;
insert into student4 values(1,'rahul',20);
select*from student4;
ALTER TABLE employee add COLUMN email varchar(100),add column skill varchar(50);
select*from student4;
ALTER TABLE student4 add COLUMN email varchar(100),add column skill varchar(50);
select*from student4;
insert into student4 values
(2,'naziya',22),
(3,'far',23),
(4,'ammu',20),
(5,'acchu',21);
select*from student4;
alter table student4 drop column email,drop column skill;
select*from student4;
insert into student4 values
(2,'naziya',22),
(3,'far',23),
(4,'ammu',20),
(5,'acchu',21);
select*from student4;
ALTER TABLE student4 add COLUMN email varchar(100),add column skill varchar(50);
select*from student4;
select name ,age from student4;
select *from student4 where age>18;
ALTER TABLE student4 add COLUMN place varchar(50);
select*from student4;
update student4 set place='kochi' where id in (1,3,5);
select*from student4;
update student4 set place='kollam' where id in (2,4);
select*from student4;
select*from student4 where age>18 and place='kochi';
select*from student4;
update student4 set age=21 where id=1;
select*from student4;
update student4 set name='rahul kumar',place='tvm' where id=1;
select*from student4;
select name ,age from student4;
use student4;
