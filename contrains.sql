CREATE DATABASE db;
use db;
CREATE TABLE STUDENTS(id int,name VARCHAR(50)not null);
INSERT INTO STUDENTS VALUES(1,'aaliya');
INSERT INTO STUDENTS VALUES(2);
SELECT*from STUDENTS;

CREATE TABLE USERS(id INT,email VARCHAR(100) UNIQUE);
INSERT INTO USERS VALUES (1, 'aaliya@gmail.com');
INSERT INTO USERS VALUES (2, 'naziya@gmail.com');
INSERT INTO USERS VALUES (3, 'aaliya@gmail.com');
SELECT*from USERS;

CREATE TABLE EMPLOYEES(EMP_id INT PRIMARY KEY,name VARCHAR(100));
INSERT INTO employees VALUES (101, 'Aaliya');
INSERT INTO employees VALUES (102, 'Naziya');
INSERT INTO employees VALUES (101, 'Anu');
SELECT*FROM EMPLOYEES;

CREATE TABLE oders(ord_id INT PRIMARY KEY,name VARCHAR(50));
INSERT INTO oders VALUES(101,'aaliya');
INSERT INTO oders VALUE(102,'Naziya');

CREATE  TABLE customers(cus_id INT primary key,ord_id int ,foreign key (ord_id) references oders(ord_id));
INSERT INTO oders VALUES (1, 101);
INSERT INTO oders VALUES (2, 105);
SELECT*FROM customers;

CREATE TABLE product (id INT PRIMARY KEY,product_name VARCHAR(50),price INT CHECK (price > 0));
INSERT INTO product VALUES (1, 'Laptop', 50000);
INSERT INTO product VALUES (2, 'Mobile', 20000);
INSERT INTO product VALUES (3, 'Mouse', -100);
SELECT*FROM product;

CREATE TABLE students_db(id INT PRIMARY KEY,name VARCHAR(50),city VARCHAR(50) DEFAULT 'Kochi');
INSERT INTO students_db VALUES(1, 'Aaliya', 'Kollam');
INSERT INTO students_db (id,name)VALUES(2, 'Naziya');
SELECT * FROM students_db;

CREATE TABLE tickets(ticket_id INT AUTO_INCREMENT,PRIMARY KEY (ticket_id));
INSERT INTO tickets VALUES (NULL);
INSERT INTO tickets VALUES (NULL);
INSERT INTO tickets VALUES (NULL);
SELECT*from tickets;

INSERT INTO tickets VALUES (100);
INSERT INTO tickets VALUES (NULL);
INSERT INTO tickets VALUES (NULL);
SELECT*from tickets;

create table passengers(gender ENUM('male','female','other'));
insert into passengers values('female');
SELECT*from passengers;
INSERT INTO employees VALUES ('Student');
SELECT*from passengers;

create table skills(tech set ('python','sql','java','c'));
INSERT INTO skills VALUES ('Python,SQL,Java');
SELECT*from skills;
INSERT INTO skills VALUES ('Python,PHP');

drop table accounts;
create table accounts(id INT UNSIGNED,name VARCHAR(50),age int UNSIGNED);
INSERT into accounts values(1,'naziya',22);
SELECT*from accounts;

INSERT INTO accounts VALUES (2, 'Anu', -20);
ALTER TABLE accounts
MODIFY age INT UNSIGNED;
INSERT INTO accounts VALUES (2, 'Anu', -20);