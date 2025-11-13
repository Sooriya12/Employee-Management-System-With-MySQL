-- Write SQL queries for the following:

-- Use an aggregate function to display the average marks of students in each department.

-- Write a query using a JOIN to display student names along with their department names.

-- Write a subquery to find students who scored more than the average marks of all students.

-- Create a stored procedure named GetTopStudents that returns all students with marks greater than 85.

create database new;
use new;
create table Department (
    dept_id int primary key,
    dept_name varchar(50)
);
insert into Department (dept_id, dept_name) values(101, 'Computer Sci'),(102, 'IT'),(103, 'ECE');

create table Students (
    student_id int primary key,
    name varchar(50),
    dept_id int,
    marks int,
   foreign key (dept_id) references Department(dept_id)
);

insert into Students (student_id, name, dept_id, marks) values
(1, 'Rahul', 101, 85),
(2, 'Priya', 102, 92),
(3, 'Karthik', 101, 76),
(4, 'Meena', 103, 88);
 
select d.dept_name, avg(s.marks) as avg_marks from Students s
join Department d on s.dept_id = d.dept_id group by d.dept_name;

select s.name as  student_name, d.dept_name
from Students s
join Department d on s.dept_id = d.dept_id;

select name, marks
from Students
where marks > (select avg(marks) from Students);

 DELIMITER //

create procedure GetTopStudents()
begin
    select* from Students where marks > 85;
END
DELIMITER ;

call GetTopStudents();


