create database company_1;
use company_1;

CREATE TABLE Employee (
EmpID int NOT NULL,
EmpName Varchar(150),
Gender Char,
Salary int,
City Char(20) 
);
--- first run the above code then below code
INSERT INTO Employee
VALUES (1, 'Arjun', 'M', 75000, 'Pune'),
(2, 'Ekadanta', 'M', 125000, 'Bangalore'),
(3, 'Lalita', 'F', 150000 , 'Mathura'),
(4, 'Madhav', 'M', 250000 , 'Delhi'),
(5, 'Visakha', 'F', 120000 , 'Mathura');

select * from Employee;
drop table Employee;

CREATE TABLE EmployeeDetail (
EmpID int NOT NULL,
Project Varchar (150),
EmpPosition Char(20),
DOJ date );

drop table EmployeeDetail;

--- first run the above code then below code
INSERT INTO EmployeeDetail
VALUES 
(1, 'P1', 'Executive', '2019-01-26'),
(2, 'P2', 'Executive', '2020-05-04'),
(3, 'P1', 'Lead', '2021-10-21'),
(4, 'P3', 'Manager', '2019-11-29'),
(5, 'P2', 'Manager', '2020-08-01');

-- 1.a) Find the list of employees whose salary ranges between 2L to 3L.
select * from employee
where salary between 
200000 and 300000;

-- 1.b) Write a query to retrieve the list of employees from the same city
select e1.empname, e1.empID,e1.city from employee as e1, employee as e2
where e1.city = e2.city and e1.empid != e2.empid;

-- 1.c) Query to find the null values in the Employee table.
SELECT * FROM Employee
WHERE EmpID IS NULL;

-- 2.a) Query to find the cumulative sum of employee’s salary.
select empid,sum(salary) over(order by empid)  as commulative_sum from employee;

-- Q2(b): What’s the male and female employees ratio.
SELECT
    (COUNT(CASE WHEN Gender = 'M' THEN 1 END) * 100.0 / COUNT(*)) AS MalePct,
    (COUNT(CASE WHEN Gender = 'F' THEN 1 END) * 100.0 / COUNT(*)) AS FemalePct
FROM Employee;

