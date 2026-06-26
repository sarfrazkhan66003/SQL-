create database class;
use class;

create table student2(
rollno int primary key,
name varchar(50),
marks int not null,
grade varchar(1),
city varchar(20)
);

insert into student2
(rollno, name, marks, grade, city)
values
(101, "Sarfraz", 78, "C", "Bhopal"),
(102, "Zafar", 93, "A", "Sitamarhi"),
(103, "Kaiser", 85, "B", "Sitamarhi"),
(104, "Ehsaan", 96, "A", "Muzafarpur"),
(105, "Ajay", 12, "F", "Bhopal"),
(106, "Farah", 82, "B", "Pune"),
(107, "Gaju", 90, "A", "Delhi");

alter table student2
add column age int not null default 19;

alter table student2
modify age varchar (2);

alter table student2
change age stu_age int;

alter table student2
drop column stu_age;

alter table stud
rename to student2;

select * from student2;