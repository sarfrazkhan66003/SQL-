create database batch;
use batch;


create table employee(
id int unique not null,
name varchar(50) not null,
department varchar(50) not null,
salary int not null
);

insert into employee(id,name,department,salary)
values
(1,'Zafar','Account',35000),
(2,'Kaiser','Civil',50000),
(3,'Ehsaan','Tech',100000);

select * from employee;