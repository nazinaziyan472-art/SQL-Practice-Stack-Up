USE SQL_Practice;
select name,marks,marks+10 as updated_marks from students;
SELECT name,marks,marks-5 as updated_marks from students;
SELECT name,marks,marks*2 as updated_marks from students;
SELECT name,marks,marks/2 as half_marks from students;
SELECT name,age,age+2 as after_2_years FROM students;
SELECT name,marks,marks*0.10 as bonus_marks from students;
select name,marks,marks+20 as bonus_marks from students;
SELECT name,marks,marks*3 as total_marks from students;
SELECT name,marks,marks%10 as remainder from students;

