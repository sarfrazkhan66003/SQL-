create database staff;
use staff;

create table teacher_tbl(
t_id int IDENTITY(100,5) primary key,
t_name varchar(50) not null,
t_qualification varchar(50) not null,
t_salary varchar(50)
);