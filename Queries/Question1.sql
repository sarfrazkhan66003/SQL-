create database student;
use student;

create table temp1(
id int,
name varchar(100),
age int,
city varchar(100),
primary key (id, name)
);

insert into temp1
(id, name, city, age)
values
(101,"Sarfraz","Sitamarhi",22),
(102,"Zafar","Sitamarhi",18),
(103,"Kaiser","Muzaffarpur",22);

select * from temp1