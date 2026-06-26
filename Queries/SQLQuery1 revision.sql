create database college;
use college;

create table student(
roll_id int,
name varchar(50),
age int,
couce varchar(50)
);

insert into student
(roll_id,name,age,couce)
values
(1,'Sarfraz',24,'Data Scince'),
(2,'Ehsan',23,'CSE'),
(3,'Adnan',22,'Python');

UPDATE student
SET couce = 'Java'
WHERE roll_id = 2;

select *  from student;

delete from student
where age<18;

alter table student
add email varchar(50);

alter table student
drop column email;

EXEC sp_rename 'student', 'college_stud';

SELECT * FROM college_stud;

