create database jnct;
use jnct;

create table studentjnct(
rollno int,
name varchar(70),
age int,
city varchar(50)
);

drop table studentjnct;

insert into studentjnct
(rollno,name,age,city)
values
(0131AD221001,'Rabani',20,'Bhopal'),
(0131AD221002,'Sarfraz',23,'Bhopal'),
(0131AD221003,'Ehsaan',24,'Bhopal');