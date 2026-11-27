CREATE DATABASE UniversityDB;
USE UniversityDB;
CREATE TABLE Departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(50) NOT NULL UNIQUE,
    location VARCHAR(50)
);
CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    city VARCHAR(50),
    department_id INT,
    admission_date DATE,
    FOREIGN KEY (department_id)
    REFERENCES Departments(department_id)
);
CREATE TABLE Instructors (
    instructor_id INT PRIMARY KEY AUTO_INCREMENT,
    instructor_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    department_id INT,
    FOREIGN KEY (department_id)
    REFERENCES Departments(department_id)
);
CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    credits INT,
    department_id INT,
    instructor_id INT,
    FOREIGN KEY (department_id)
    REFERENCES Departments(department_id),
    FOREIGN KEY (instructor_id)
    REFERENCES Instructors(instructor_id)
);
CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    grade DECIMAL(5,2),
    FOREIGN KEY (student_id)
    REFERENCES Students(student_id),
    FOREIGN KEY (course_id)
    REFERENCES Courses(course_id)
);
CREATE TABLE Class_Schedule (
    schedule_id INT PRIMARY KEY AUTO_INCREMENT,
    course_id INT,
    day_of_week VARCHAR(20),
    start_time TIME,
    end_time TIME,
    room_number VARCHAR(20),
    FOREIGN KEY (course_id)
    REFERENCES Courses(course_id)
);
SHOW TABLES;
INSERT INTO Departments (department_name, location)
VALUES
('Computer Science', 'Block A'),
('Commerce', 'Block B'),
('Mathematics', 'Block C'),
('Physics', 'Block D'),
('English', 'Block E');
SELECT*FROM Departments;

INSERT INTO Students
(student_name, email, phone, city, department_id, admission_date)
VALUES
('Anu', 'anu@gmail.com', '9876501001', 'Kollam', 1, '2025-06-10'),
('Rahul', 'rahul@gmail.com', '9876501002', 'Kochi', 1, '2025-06-11'),
('Meera', 'meera@gmail.com', '9876501003', 'Trivandrum', 2, '2025-06-12'),
('Arjun', 'arjun@gmail.com', '9876501004', 'Kollam', 3, '2025-06-13'),
('Diya', 'diya@gmail.com', '9876501005', 'Kochi', 4, '2025-06-14'),
('Nikhil', 'nikhil@gmail.com', '9876501006', 'Alappuzha', 1, '2025-06-15'),
('Sneha', 'sneha@gmail.com', '9876501007', 'Trivandrum', 5, '2025-06-16'),
('Akhil', 'akhil@gmail.com', '9876501008', 'Kochi', 2, '2025-06-17'),
('Riya', 'riya@gmail.com', '9876501009', 'Kollam', 3, '2025-06-18'),
('Vishnu', 'vishnu@gmail.com', '9876501010', 'Trivandrum', 4, '2025-06-19');
SELECT*FROM Students;

INSERT INTO Instructors
(instructor_name, email, department_id)
VALUES
('Lakshmi', 'lakshmi@gmail.com', 1),
('Mathew', 'mathew@gmail.com', 2),
('Suresh', 'suresh@gmail.com', 3),
('Nisha', 'nisha@gmail.com', 4),
('Joseph', 'joseph@gmail.com', 5);
SELECT*FROM Instructors;

INSERT INTO Courses
(course_name, credits, department_id, instructor_id)
VALUES
('Database Management', 4, 1, 1),
('Python Programming', 3, 1, 1),
('Business Accounting', 3, 2, 2),
('Business Statistics', 4, 2, 2),
('Applied Mathematics', 4, 3, 3),
('Physics', 3, 4, 4),
('English Communication', 2, 5, 5),
('Data Structures', 4, 1, 1);
SELECT*FROM Courses;

INSERT INTO Enrollments
(student_id, course_id, enrollment_date, grade)
VALUES
(1, 1, '2025-07-01', 88),
(1, 2, '2025-07-01', 91),
(2, 1, '2025-07-02', 76),
(2, 8, '2025-07-02', 82),
(3, 3, '2025-07-03', 85),
(3, 4, '2025-07-03', 79),
(4, 5, '2025-07-04', 92),
(5, 6, '2025-07-05', 74),
(6, 1, '2025-07-06', 69),
(6, 8, '2025-07-06', 87),
(7, 7, '2025-07-07', 95),
(8, 3, '2025-07-08', 72),
(9, 5, '2025-07-09', 81),
(10, 6, '2025-07-10', NULL),
(10, 7, '2025-07-10', NULL);
SELECT*FROM Enrollments;


INSERT INTO Class_Schedule
(course_id, day_of_week, start_time, end_time, room_number)
VALUES
(1, 'Monday', '09:00:00', '10:00:00', 'A101'),
(2, 'Tuesday', '10:00:00', '11:00:00', 'A102'),
(3, 'Monday', '11:00:00', '12:00:00', 'B201'),
(4, 'Wednesday', '09:00:00', '10:00:00', 'B202'),
(5, 'Thursday', '10:00:00', '11:00:00', 'C301'),
(6, 'Friday', '09:00:00', '10:00:00', 'D401'),
(7, 'Tuesday', '12:00:00', '13:00:00', 'E501'),
(8, 'Friday', '11:00:00', '12:00:00', 'A103');

SELECT * FROM Departments;
SELECT * FROM Students;
SELECT * FROM Instructors;
SELECT * FROM Courses;
SELECT * FROM Enrollments;
SELECT * FROM Class_Schedule;

update Students set phone='9995445871' where student_id=1;
DELETE FROM courses where course_id=8;

SELECT *
FROM Enrollments
WHERE course_id = 8;

#aggregation and grouping

SELECT Departments.department_name ,count(Students.student_id) as total_student
from Departments
Left join Students
on Departments.department_id=Students.department_id
GROUP BY Departments.department_id,Departments.department_name;

SELECT Instructors.instructor_name,count(Courses.course_id) as total_course
from Instructors
left join courses 
on Instructors.instructor_id=Courses.instructor_id
group by Instructors.instructor_id,Instructors.instructor_name;

SELECT c.course_name,avg(e.grade) as avg_grade
from Courses c
join Enrollments e
on c.course_id=e.course_id
GROUP BY c.course_name;

SELECT d.department_name,count(s.student_id) as total_students
from Departments d
join Students s
on d.department_id=s.department_id
GROUP BY d.department_name
ORDER BY total_students DESC
LIMIT 1;

SELECT*from Students where student_id not in ( SELECT student_id from Enrollments);

SELECT*from Instructors WHERE instructor_id in(SELECT instructor_id from Courses 
GROUP BY instructor_id 
HAVING count(course_id)=(SELECT max(course_count)
FROM (
            SELECT COUNT(course_id) AS course_count
            FROM Courses
            GROUP BY instructor_id
        ) AS temp
    )
);

SELECT
    s.student_name,
    c.course_name,
    e.grade
FROM Students s
JOIN Enrollments e
ON s.student_id = e.student_id
JOIN Courses c
ON e.course_id = c.course_id;
