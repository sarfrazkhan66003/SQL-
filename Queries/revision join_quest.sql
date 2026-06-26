create database college;
use college;

create table student(
stud_id int primary key,
name varchar (50),
city varchar(50)
);

create table marks(
stud_id int primary key,
marks int
);

insert into student
(stud_id,name,city)
values
(1,'Ayan','Bhopal'),
(2,'Rahul','Indore'),
(3,'Neha','Bhopal'),
(4,'Puja','Delhi');

insert into marks
(stud_id,marks)
values
(1,85),
(2,72),
(3,90);

select * from marks;

-- Write a query to display student name and marks.
select name from student as s
inner join marks as m
on s.stud_id = m.stud_id;

-- Write a query to display all students even if they don’t have marks
select name from student as s
left join marks as m
on s.stud_id = m.stud_id;

-- Write a query to display only students who have marks.
select name from student as s
right join marks as m
on s.stud_id = m.stud_id;

-- Write a query to display students from Bhopal along with their marks.
select * from student as s
inner join marks as m
on s.stud_id = m.stud_id
where s.city ="Bhopal";

-- Write a query to display student name, city, and marks.
select * from student as s
right join marks as m
on s.stud_id = m.stud_id
union
select * from student as s
left join marks as m
on s.stud_id = m.stud_id;

-- Write a query to find students whose marks are greater than 80.
select * from student as s
inner join marks as m
on s.stud_id = m.stud_id
where m.marks > 80;

-- Write a query to display all students and their marks (if any).
select * from student as s
right join marks as m
on s.stud_id = m.stud_id;

-- Write a query to find students who do NOT have marks.
select * from student as s
left join marks as m
on s.stud_id = m.stud_id
where marks is null;

-- Write a query to count how many students have marks.
select count(name) from student as s
inner join marks as m
on s.stud_id = m.stud_id;

-- Write a query to display student names in ascending order with their marks.
select * from student as s 
left join marks as m
on s.stud_id = m.stud_id
order by marks;














