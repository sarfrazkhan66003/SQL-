--- Q2: Display highest and lowest salary --- 
create database d_company;
use d_company;

drop table if exists employe;
create table employe
(
	id 			int primary key ,
	name 		varchar(100),
	dept 		varchar(100),
	salary 		int
);
insert into employe values(1, 'Alexander', 'Admin', 6500);
insert into employe values(2, 'Leo', 'Finance', 7000);
insert into employe values(3, 'Robin', 'IT', 2000);
insert into employe values(4, 'Ali', 'IT', 4000);
insert into employe values(5, 'Maria', 'IT', 6000);
insert into employe values(6, 'Alice', 'Admin', 5000);
insert into employe values(7, 'Sebastian', 'HR', 3000);
insert into employe values(8, 'Emma', 'Finance', 4000);
insert into employe values(9, 'John', 'HR', 4500);
insert into employe values(10, 'Kabir', 'IT', 8000);

select * from employe;



-- Solution:

select * 
, max(salary) over(partition by dept order by salary desc) as highest_sal
, min(salary) over(partition by dept order by salary desc
                  range between unbounded preceding and unbounded following) as lowest_sal
from employe;


