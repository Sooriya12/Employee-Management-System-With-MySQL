
-- 1 Write an SQL query to create a table Students with columns id (INT), name (VARCHAR(50)), and marks (INT).
create database college;
use college;
create table students(
id int primary key,
name varchar(100),
marks int
);

-- 2 Insert a record into the Students table with values (1, 'Rahul', 85).
insert into students values(1,'Rahul',85);

-- 3 Write a query to update marks of student with id = 1 to 90.
update students set marks=90 where id=1;

-- 4 Display all students whose marks are greater than 
select* from students where marks>75;

-- 5 Write a query to find the average marks of all students.
select avg(marks) as average_marks from students;

-- 6 Retrieve the second highest mark from the students table.
select max(marks) as second_high_mark from students where marks < (select max(marks) from students);

-- 7 Write a query to display the current date and time using MySQL function.
select now() as cur_time;
select * from students;
-- 8 Write a query using LEFT JOIN between Students and Courses tables on id.
CREATE TABLE Course (
    course_id INT,
    course_name VARCHAR(50),
    student_id INT
);
INSERT INTO Course (course_id, course_name, student_id) VALUES
(101, 'Dads', 1),
(102, 'It', 2);
SELECT S.name, C.course_name
FROM Students S
LEFT JOIN Course C ON S.id = C.student_id;

-- 9 Create a view named Top Students that shows students with marks greater than 80.
create view  top_students as
select id,name,marks 
from students
 where marks > 80;

-- 10 Write a query to create a trigger that automatically sets marks to 0 if a negative value is inserted
DELIMITER //

CREATE TRIGGER negative
BEFORE INSERT ON Students
FOR EACH ROW
BEGIN
    IF NEW.marks < 0 THEN
        SET NEW.marks = 0;
    END IF;
END //

DELIMITER ;