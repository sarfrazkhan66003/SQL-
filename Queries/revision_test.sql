create database company;
use company;

create table employees(
empid int primary key,
empname varchar(50),
department varchar(50),
salary int,
city varchar(50)
);


insert into employees
(empid,empname,department,salary,city)
values
(1,'sarfraz','HR',100000,'sitamarhi'),
(2,'rabani','finance',90000,'siwan'),
(3,'ehsaan','IT',80000,'Muzaffarpur'),
(4,'Adnan','Civil',75000,'Mumbai'),
(5,'Kaiser','Engineer',82000,'Dumra');


update employees
set salary = salary + (salary/100)*10
where empid in (3,5);

select * from employees;

-- Display the top 5 highest paid employees from the employees table.
select * from employees
order by salary desc limit 3;

-- Find the total and average salary for each department
select department,
sum(salary) as sum_salary,
avg (salary) as avg_salary
from employees
group by department;

-- show department where the average salary is greater than 60000
select department,
avg(salary) as avg_salary
from employees
group by department
having avg(salary)>60000;

-- display employees whose name ends with the letter 'n'
select * from employees
where empname like '%n%';

-- show all employees whose salary is not between 40000 and 80000
select * from employees
where salary not between 40000 and 80000;

-- list the total number of employees each city and sort the result by employee count(highest first)
select city,
count(empid) from employees
group by city
order by count(empid) desc;

--  Display employee whose department is either 'HR,finance or IT' sorted by salary in descending order 
select * from employees
where department in ('HR','Finance','IT')
order by salary desc;

-- find the maximum and minimum salary for each department and only show those department having more than 3 employees
select department,
max(salary) as max_salary,
min(salary) as min_salary,
count(*) from employees
group by department
having count(*)>3;

-- add a new column joiningdate(Date) to the employees table, then update a few rows manually
alter table employees
add joiningdate date;

update employees 
set joiningdate = '2022-05-10'
where empid = 1;

update employees 
set joiningdate = '2022-11-05'
where empid = 2;

update employees 
set joiningdate = '2023-04-20'
where empid = 5;

select empid,empname,joiningdate from employees;

-- change the data type of the age column from int to small int
alter table employees
modify age smallint;

-- Dispaly each city name and total salary paid to employees in that city,sorted by total salary(hihest first)
select city,
sum(salary) as total_salary from employees
group by city 
order by total_salary desc;

-- show the department name and average salary, but only for departments where average salary is less than 50000
select department,
avg(salary) as avg_salary from employees
where salary < 50000
group by department;

-- find the second highest salary from the employees table
SELECT MAX(salary) AS second_highest_salary
FROM employees
WHERE salary < (SELECT MAX(salary) FROM employees);

-- Rename the table employees to company employees
alter table employees
rename to company_emp;

-- Delete all employees who donot belong to any department(Null department)
delete from company_emp
where department is null;

SET SQL_SAFE_UPDATES = 0;
