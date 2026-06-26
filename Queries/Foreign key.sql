create database school_mangement;
use school_mangement;


create table student2(
rollno int primary key,
name varchar(50),
marks int not null,
grade varchar(1),
city varchar(20),
age int default 22 
);

create table dept(
id int primary key,
name varchar(50)
);


create table taecher(
id int primary key,
name varchar(50),
dept_id int,
foreign key (dept_id) references dept(id)
);

insert into student2
(rollno, name, marks, grade, city, age)
values
(101, "Sarfraz", 78, "C", "Bhopal", 22),
(102, "Zafar", 93, "A", "Sitamarhi", 20),
(103, "Kaiser", 85, "B", "Sitamarhi", 22),
(104, "Ehsaan", 96, "A", "Muzafarpur", 20),
(105, "Ajay", 12, "F", "Bhopal", 22),
(106, "Farah", 82, "B", "Pune", 19),
(107, "Gaju", 90, "A", "Delhi", 20);

select * from student2;
