create database college1;
use college1;

create table student1(
rollno int primary key,
name varchar(50),
marks int not null,
grade varchar(1),
city varchar(20),
age int default 22 
);
insert into student1
(rollno, name, marks, grade, city, age)
values
(101, "Sarfraz", 78, "C", "Bhopal", 22),
(102, "Zafar", 93, "A", "Sitamarhi", 20),
(103, "Kaiser", 85, "B", "Sitamarhi", 22),
(104, "Ehsaan", 96, "A", "Muzafarpur", 20),
(105, "Ajay", 12, "F", "Bhopal", 22),
(106, "Farah", 82, "B", "Pune", 19),
(107, "Gaju", 90, "A", "Delhi", 20);

select * from student1;

select distinct city from student1;

select * 
from student1 
where marks > 80;

select * 
from student1 
where city = "Sitamarhi";

select * from student1 where marks + 10 > 100;
select * from student1 where marks = 90 ;
select * from student1 where marks > 90;
select * from student1 where marks != 90 ;
select * from student1 where marks - 10 ;
select * from student1 where marks * 10 > 100;

select * from student1 where marks > 80 and city = "Sitamarhi";
select * from student1 where marks > 90 or city = "Sitamarhi";
select * from student1 where marks between 80 and 90;
select * from student1 where city in ("Sitamarhi", "Bhopal");
select * from student1 where city not in ("Sitamarhi", "Bhopal");

select * from student1 where marks > 70 limit 3;

select * from student1 order by city asc;
select * from student1 order by marks asc;
select * from student1 order by marks desc;
select * from student1 order by marks desc limit 3;

select max(marks) from student1;
select min(marks) from student1;
select avg(marks) from student1;
select count(marks) from student1;
select sum(marks) from student1;

select city, count(name)
from student1
group by city;

select city
from student1
group by city;

select city, name, marks, count(rollno)
from student1
group by city , name, marks;

select city, avg(marks)
from student1
group by city
order by city asc;
