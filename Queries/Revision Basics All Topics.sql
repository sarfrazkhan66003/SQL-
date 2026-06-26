create database company;
use  company;

CREATE TABLE employees
(
emp_no INT NOT NULL,
first_name VARCHAR(20) NOT NULL,
last_name VARCHAR(20) NOT NULL,
salary INT,
birth_date DATE NOT NULL,
gender ENUM ('M','F') NOT NULL,
joining_date DATE NOT NULL,
department VARCHAR(20),
PRIMARY KEY (emp_no)
);


INSERT INTO employees (`emp_no`, `first_name`, `Last_name`, `salary`, `birth_date`, `gender`,
`joining_date`,`department`)
VALUES
(1001, 'James', 'Bond', 45300, '1998-01-19', 'M', '2020-11-29', 'Marketing'),
(1002 , 'Robert', 'Lee', 69410, '1998-09-02', 'M', '2019-12-26', 'IT'),
(1003, 'Mary', 'Wood', 39518, '1997-11-07', 'F', '2019-09-12', 'Business Development'),
(1004, 'John', 'Cole', 36264, '1999-02-01', 'M', '2021-04-14', 'HR'),
(1005, 'Jennifer', 'Gill', 48941, '1996-06-05', 'F', '2019-06-28', 'Marketing'),
(1006, 'Michael', 'Watts', 23800, '1999-04-16', 'M', '2022-06-09', 'HR'),
(1007, 'David', 'Mills', 39400, '1998-04-26', 'M', '2021-10-17', 'IT'),
(1008, 'William', 'Hill', 26392, '1999-10-21', 'M', '2019-09-30', 'Business Development'),
(1009, 'Linda', 'Potter', 55231, '1998-01-24', 'F', '2021-08-07', 'Finance'),
(1010, 'Richard', 'Martin', 25600, '1996-08-07', 'M', '2021-03-23', 'IT'),
(1011, 'Susan', 'Hall', 54152, '1999-12-27', 'F', '2020-08-07', 'Finance'),
(1012, 'Joseph', 'Turner', 60556, '1997-05-13', 'M', '2019-09-02', 'Marketing'),
(1013, 'Mary', 'Gill', 58246, '1999-01-21', 'F', '2021-04-30', 'Business Development'),
(1014, 'Thomas', 'Ryan', 23676, '1996-10-12', 'M', '2022-03-02', 'IT'),
(1015, 'Charles', 'Williams', 57226, '2000-01-29', 'M', '2019-11-05', NULL),
(1016, 'Jessica', 'Clark', NULL, '2000-01-25', 'F', '2020-01-24', 'IT'),
(1017, 'Nancy', 'Parker', 66900, '1996-10-24', 'F', '2022-01-09', 'Finance'),
(1018, 'Betty', 'Barker', 35288, '1998-11-13', 'F', '2019-12-26', 'HR'),
(1019, 'Christopher', 'Gibson', 59341, '1998-04-23', 'M', '2019-05-02', 'Marketing'),
(1020, 'Daniel', 'Elliott', 44012, '1999-01-21', 'M', '2023-01-08', 'IT'),
(1021, 'David', 'Mills', NULL, '1998-01-24', 'M', '2019-12-26', 'IT'),
(1022, 'Sarah', 'Harrison', 44692, '1996-03-20', 'F', '2020-05-03', 'Finance'),
(1023, 'Matthew', 'Hill', 41365, '1998-05-16', 'M', '2019-05-23', 'IT'),
(1024, 'Anthony', 'Miller', 56794, '1996-06-30', 'M', '2019-02-28', 'Business Development'),
(1025, 'Mark', 'Wood', 65120, '1998-10-29', 'M', '2020-07-30', 'Business Development'),
(1026, 'Elizabeth', 'Walker', 47030, '1998-08-11', 'F', '2021-06-18', NULL),
(1027, 'Barbara', 'Anderson', NULL, '1999-12-27', 'F', '2021-03-14', 'HR'),
(1028, 'Jessica', 'Clark', 63836, '1998-01-24', 'F', '2021-05-23', 'IT'),
(1029, 'Nancy', 'Cole', 63669, '2000-01-26', 'F', '2019-12-26', 'Finance'),
(1030, 'Joe', 'Brooks', 44000, '1999-08-05', 'M', '2021-03-09', 'Business Development');

INSERT INTO employees VALUES
(1032, 'Aman', 'Verma', 62000, '1999-03-14', 'M', '2025-08-12', 'IT'),
(1033, 'Pooja', 'Sharma', 58000, '1998-07-21', 'F', '2025-09-05', 'HR'),
(1034, 'Rohit', 'Singh', 71000, '1997-11-02', 'M', '2025-10-18', 'Finance'),
(1035, 'Neha', 'Gupta', 54000, '2000-02-09', 'F', '2025-11-22', 'Marketing'),
(1036, 'Arjun', 'Mehta', 68000, '1998-05-30', 'M', '2026-01-10', 'IT');

INSERT INTO employees VALUES
(1037, 'Adnan', 'Shaikh', 50000, '2007-08-06', 'M', '2025-12-01', 'IT');

CREATE TABLE department (
    dept_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL
);

INSERT INTO department (dept_id, department_name) VALUES
(1, 'Marketing'),
(2, 'IT'),
(3, 'Business Development'),
(4, 'HR'),
(5, 'Finance');

SELECT * FROM department;

ALTER TABLE employees
ADD COLUMN dept_id INT;




CREATE TABLE `product_jan` (
`prod_id` int NOT NULL,
`prod_name` varchar(45) NOT NULL,
`price` decimal(10,0) NOT NULL,
`quantity` int NOT NULL,
`expiry_date` date NOT NULL,
PRIMARY KEY (`prod_id`)
);

INSERT INTO `product_jan` VALUES
(1,'Chocolate',10,15,'2024-05-10'),
(2,'Biscuits',20,10,'2025-10-30'),
(3,'Noodles',60,5,'2025-11-01'),
(4,'Peanuts',15,20,'2024-06-06'),
(5,'Lays',25,30,'2025-05-17'),
(6,'Oats',40,25,'2025-02-14'),
(7,'Almonds',150,6,'2026-01-18'),
(8,'Pickle',80,3,'2024-12-25');

CREATE TABLE `product_feb` (
`prod_id` int NOT NULL,
`prod_name` varchar(45) NOT NULL,
`price` decimal(10,0) NOT NULL,
`quantity` int NOT NULL,
`expiry_date` date NOT NULL,
PRIMARY KEY (`prod_id`)
);


INSERT INTO `product_feb` VALUES
(1,'Cold Drink',90,10,'2024-08-21'),
(2,'Milk',30,50,'2023-06-20'),
(3,'Noodles',60,5,'2025-11-01'),
(4,'Oil',65,18,'2024-02-28'),
(5,'Lays',25,30,'2025-05-17'),
(6,'Oats',40,25,'2025-02-14');

CREATE TABLE products (
prod_id char(10) NOT NULL,
vend_id char(10),
prod_name char(255) NOT NULL,
prod_price decimal(8,2) NOT NULL,
prod_desc text,
PRIMARY KEY (prod_id),
FOREIGN KEY (vend_id) REFERENCES vendors (vend_id)
);


INSERT INTO
Products(prod_id, vend_id, prod_name, prod_price, prod_desc)
VALUES
('BR01', 'BRS01', '8 inch teddy bear', 5.99, '8 inch teddy bear, comes with cap and jacket'),
('BR02', NULL, '12 inch teddy bear', 8.99, '12 inch teddy bear, comes with cap and jacket'),
('BR03', 'BRS01', '18 inch teddy bear', 11.99, '18 inch teddy bear, comes with cap and jacket'),
('BNBG01', 'DLL01', 'Fish bean bag toy', 3.49, 'Fish bean bag toy, complete with bean bag worms with which to feed it'),
('BNBG02', 'DLL01', 'Bird bean bag toy', 3.49, 'Bird bean bag toy, eggs are not included'),
('BNBG03', NULL, 'Rabbit bean bag toy', 3.49, 'Rabbit bean bag toy, comes with bean bag carrots'),
('RGAN01', 'DLL01', 'Raggedy Ann', 4.99, '18 inch Raggedy Ann doll'),
('RYL01', 'FNG01', 'King doll', 9.49, '12 inch king doll with royal garments and crown'),
('RYL02', 'FNG01', 'Queen doll', 9.49, '12 inch queen doll with royal garments and crown');

CREATE TABLE product_1 (
 prod_id char(10) NOT NULL,
 prod_name char(255) NOT NULL,
 price decimal(8,2) NOT NULL,
 quantity int(10),
 PRIMARY KEY (prod_id)
);
INSERT INTO Product_1(prod_id, prod_name, price, quantity)
VALUES('BR01', '8 inch teddy bear', 5.99, 8),
('BR02', '12 inch teddy bear', 8.99,12),
('BR03', '18 inch teddy bear', 11.99, 18),
('BNBG01', 'Fish bean bag toy', 3.49, 7),
('BNBG02', 'Bird bean bag toy', 3.49, 20),
('BNBG03', 'Rabbit bean bag toy', 3.49, 9),
('RGAN01', 'Raggedy Ann', 4.99, 15),
('RYL01', 'King doll', 9.49, 12),
('RYL02', 'Queen doll', 9.49, 26);



CREATE TABLE vendors (
vend_id char(10) NOT NULL,
vend_name char(50) NOT NULL,
vend_address char(50) ,
vend_city char(50),
vend_state char(5),
vend_zip char(10),
vend_country char(50),
PRIMARY KEY (vend_id)
);

INSERT INTO vendors
(vend_id, vend_name, vend_address, vend_city, vend_state, vend_zip, vend_country)
VALUES
('BRS01','Bears R Us','123 Main Street','Bear Town','MI','44444', 'USA'),
('BRE02','Bear Emporium','500 Park Street','Anytown','OH','44333', 'USA'),
('DLL01','Doll House Inc.','555 High Street','Dollsville','CA','99999', 'USA'),
('FRB01','Furball Inc.','1000 5th Avenue','New York','NY','11111', 'USA'),
('FNG01','Fun and Games','42 Galaxy Road','London', NULL,'N16 6PS', 'England'),
('JTS01','Jouets et ours','1 Rue Amusement','Paris', NULL,'45678', 'France');

SELECT * FROM employees;
SELECT * FROM vendors;
SELECT * FROM products;
SELECT * FROM product_jan;
SELECT * FROM product_feb;


-- Interview Level Questions

-- How to find the third highest salary from the Employee table?
select *,max(salary) from employees
group by emp_no
order by salary desc 
limit 2,1;

-- Write a query to find the Nth highest salary without using TOP or LIMIT.
SELECT salary FROM employees e1
WHERE 1 = (
 SELECT COUNT(DISTINCT salary) FROM employees 
e2 WHERE e2.salary > e1.salary );

-- Find duplicate employee names in the Employee table.
select first_name,count(*) as dublicate_name from employees
group by first_name
having dublicate_name > 1;

-- Write a query to separate even and odd-numbered records in a table
Select *,
case
    when emp_no % 2 = 0 then 'Even'
    else 'Odd'
end as record_type
from employees;

-- How do you fetch the first and last records from the Employee table?
select * from employees
order by emp_no asc
limit 1;

select * from employees
order by emp_no desc
limit 1;

-- How to copy all rows from one table to another using SQL?
INSERT INTO employees_backup
SELECT * FROM employees;

CREATE TABLE employees_backup AS
SELECT * FROM employees;


--  How do you retrieve all employees working in the same department?
select department,count(*) as total_emp from employees
where department is not null
group by department;

--  Write a query to fetch the last 3 inserted records from the Employee table
select * from employees
order by joining_date desc
limit 3;

--  Find employees whose names end with the letter 'A' and are exactly 5 characters long.
select * from employees
where first_name like 'A%'
and char_length(first_name) = 5;

--  -- where Clause
-- 1) Write a query to display all the records of the employee whose
-- joining_date is after 20 March 2022.
select * from employees
where joining_date > '2020-03-20';

-- 2) Write a query to display emp_no, first_name, last_name, department of
-- the employee whose department is ‘Finance’.
select emp_no, first_name, last_name from employees
where department = 'Finance';

-- 3) Write a query to display emp_no, salary, department of the employee
-- whose salary is below 35000.
select emp_no, salary from employees 
where salary < 35000;

-- 4) Write a query to display all the records of the employee whose birth_date
-- is after or equal to 24 January 1998.
select * from employees
where birth_date >= '1998-01-24';

-- 5) Write a query to display emp_no, first_name, department of
-- the employee whose department is other than ‘IT’.
select emp_no, first_name from employees
where department != 'IT';

-- 6) Write a query to display all the records of the employee whose
-- emp_no is 1010 or below 1010.
select * from employees
where emp_no >=1010 ;

-- 7) Write a query to display unique first_name of the employee whose
-- gender is Male.
select distinct first_name , last_name from employees
where gender = 'M';

-- 8) Write a query to display emp_no, first_name , salary and add 10000
-- to the salary of the employee whose salary is below 25000 and
-- display final salary as column name ‘final_salary’.
select emp_no,first_name,salary,salary + 10000 as final_salary from employees
where salary  < 25000;

-- 9) Write a query to display emp_no and full name of the employee
-- with the column name as ‘full_name’ and the emp_no should be
-- more than 1015.
select emp_no,concat(first_name ,' ', last_name) as full_name from employees
where emp_no > 1015;


-- -- and or, not
-- 1) Write a query to display all the records of the employee who either
-- belong to 'HR' department or ‘Marketing’ department.
select * from employees
where department = 'HR' or department = 'Marketing';

-- 2) Write a query to get the emp_no, first_name and salary of the
-- employee whose emp_no is more than 1010 and salary is also more
-- than 40000.
select emp_no, first_name, salary  from employees 
where emp_no < 1010 and salary < 40000;

-- 3) Write a query to display all the records of the employee whose
-- gender is Female and they don’t belong to ‘IT’ department.
select * from employees 
where gender = 'f' and department != 'IT';

-- 4) Write a query to get emp_no, department, salary and joining_date of
-- the employee who either joined the company after 1 April 2020 or
-- who has salary below 33000.
select emp_no, department, salary, joining_date from employees
where joining_date >'2020-04-01' or salary >33000;

-- 5) Write a query to get all the records of the employee whose gender is
-- Male and their department should either be ‘Business Development’
-- or ‘Marketing’ or ‘Finance’.
select * from employees 
where gender = 'M'  and department in ('Business Development' , 'Marketing' ,'Finance');

-- 6) Write a query to get emp_no, first_name and birth_date of the
-- employee whose emp_no is below 1020 and birth_date should not
-- be more than 9 March 1999.
select emp_no, first_name, birth_date from employees
where emp_no > 1020 or birth_date > '1999-03-09';

-- 7) Write a query to display all the records of the employee whose first
-- name is ‘David’ or ‘Mary’ and last name should not be ‘Gill’
select * from employees
where first_name ='David' or first_name = 'mary' and last_name != 'gill';

-- -- Between,in
-- 1) Write a query to get all the details of the employee who joined the
-- company between 1st March 2019 to 1st April 2021.
select * from employees
where joining_date between '2019-03-01' and '2021-04-01';

-- 2) Write a query to get first_name, last_name and salary of the
-- employee whose last_name is Gill, Hill, Mills or Hall.
select first_name, last_name, salary from employees
where last_name in ('Gill','Hill','Mills','Hall');

-- 3) Write a query to display all the details of the employee whose salary
-- is not between 40000 to 50000.
select * from employees
where salary between 40000 and 50000;

-- 4) Write a query to get emp_no, first_name, salary and department of
-- the employee whose department is not Marketing, HR and Finance.
-- And the column name for department will be ‘other_department’.
select emp_no,first_name,salary,department as other_department from employees
where department not in ("Marketing","HR","Finance");

-- 5) Write a query to get all the details of the employee whose emp_no is
-- more than 1020 and the first name of the employee is David, Mark,
-- Joe.
select * from employees
where emp_no > 1020 and first_name = "david" or
first_name = "Mark" or
first_name = "joe";

-- 6) Write a query to get all the details of the employee whose gender is
-- female and birth_date is between 9 July 1997 to 9 July 1998.
select * from employees
where gender = 'F' and birth_date between '1997-07-09' and '1998-07-09';

-- -- LIKE & Wildcard -- 
-- 1) Select all employees whose first name ends with 'y'.
select * from employees
where first_name like '%y';

-- 2) Select all employees whose date of birth is in April.
select * from employees
where birth_date like '%04%';

-- 3) Select emp_no , first name and department of the employees whose
-- department does not contains the word ‘ing’.
select emp_no, first_name,department from employees
where department not like '%ing';

-- 4) Select all employees whose last name starts with ‘w’ and has
-- emp_no more than 1015.
select * from employees
where last_name like 'w%' and emp_no > 1015;

-- 5) Select first_name and last_name of the employee with a first_name
-- that start with “j” and are at least 4 characters in length.
select first_name,last_name from employees 
where first_name like 'j%'and
char_length(first_name)>= 4;

-- 6) Select all employees whose last name contains ‘ill’ and has salary
-- between 30000 and 50000.
select * from employees
where last_name like '%ill%' and
salary between 30000 and 50000;

-- 7) Select emp_no, first_name and last_name of the employee whose
-- first name starts with 'S' and whose last name contains at least two 'l'
-- characters.
Select emp_no, first_name , last_name from employees
where first_name like "s%" and (
length(last_name) - length(replace(lower(last_name),'l',''))
) >=2;


-- 8) Select all employees whose joining date is either June 2022 or June
-- 2021 and emp_no is not between 1011 and 1020.

SELECT *
FROM employees
WHERE 
      (
        joining_date BETWEEN '2022-06-01' AND '2022-06-30'
        OR
        joining_date BETWEEN '2021-06-01' AND '2021-06-30'
      )
  AND emp_no NOT BETWEEN 1011 AND 1020;

-- -- IS NULL | IS NOT NULL | IFNULL()

-- 1) Display all the details of the employees whose emp_no is more than
-- 1020 and salary is not available.
select * from employees
where emp_no > 1020 and salary is null;

-- 2) Retrieve those employee whose last_name is null.
select * from employees
where last_name is null;

-- 3) Retrieve emp_no, first_name, salary and department of those
-- employees who works in any department.
select emp_no, first_name,salary, department from employees
where department is not null;

-- 4) Get emp_no, first_name , salary and the annual salary of the employees as column name “annual salary”. 
-- If salary is not available, then display “NA” in result set.
SELECT 
    emp_no,
    first_name,
    salary,
    IFNULL(salary * 12, 'NA') AS `annual salary`
FROM employees;


-- 5) Write a query to retrieve those employees who is Female and who
-- doesn’t belong to any department
select * from employees
where gender = 'F' and department is null;

-- -- ORDER BY
-- 1) Write a SQL query to retrieve all the records with joining_date sorted
-- in descending order.
select * from employees
order by joining_date desc;

-- 2) Write an SQL query to retrieve all records from employee table and
-- sort them by last name in ascending order.
select * from employees 
order by last_name asc;

-- 3) Retrieve emp_no, first_name, gender and salary from the employee
-- table whose salary is not NULL and sort them by gender in ascending
-- order, then by first name in ascending order.
select emp_no,first_name,gender, salary from employees
where salary  is not null  order by gender,first_name;

-- 4) Get all those employee from the employee table whose emp_no is
-- between 1011 and 1020 and sort them by emp_no in descending
-- order.
select * from employees
where emp_no between 1011 and 1020 
order by emp_no desc;

-- 5) Write a SQL query to retrieve unique First name and sort First Name
-- in ascending order.
select distinct first_name from employees
order by first_name asc;

-- 6) Retrieve emp_no, first_name, department and birth_date from the
-- employee table whose department contains only two character and
-- sort them by department in ascending order then by birth_date in
-- descending order
select emp_no,first_name,department,birth_date from employees
where char_length(department) =2
order by department asc,birth_date desc;

-- -- LIMIT & OFFSET
-- 1) Return all rows from the "employee" table, but only show the first 10
-- rows.
select * from employees 
limit  10;

-- 2) Return the next 10 rows from the " employee " table (i.e. rows with
-- emp_no 1011-1020):
select * from employees
limit 10,10;

-- 3) Fetch emp_no, first name ,last name , joining date of 6 employees
-- who recently joined the company
select emp_no,first_name,last_name,joining_date from employees
order by joining_date desc
limit 6;

-- 4) Retrieve all the details of the 2 youngest employees from the
-- “employee” table.
select * from employees
order by joining_date desc
limit 2;

-- 5) Retrieve all the details of the 3 eldest male employees from the
-- “employee” table.
select * from employees 
where gender = 'M'
order by joining_date asc
limit 3;

-- 6) Retrieve emp_no, first name and salary of 3 highest paid employees
-- from the “employee” table.
select emp_no,first_name,salary from employees
order by salary desc
limit 3;

-- 7) Retrieve all the details of 3 lowest paid employees who belongs to IT
-- department from the “employee” table.
SELECT * 
FROM employees 
WHERE department = 'IT' AND salary IS NOT NULL
ORDER BY salary ASC
LIMIT 3;

-- 8) Retrieve the details of the first three employees in the "employee"
-- table whose first name starts with the letter "J", sorted in
-- alphabetical order by their first names.

select * from employees
where first_name like 'j%'
order by first_name asc
limit 3;

-- -- TOP | FETCH FIRST
-- 1) Return all rows from the "employee" table, but only show the first 10
-- rows.
select * from employees
limit 10;

-- 2) Fetch emp_no, first name ,last name , joining date of 6 employees
-- who recently joined the company
select emp_no,first_name,last_name,joining_date from employees
order by joining_date desc
limit 6;

-- 3) Retrieve all the details of the 2 youngest employees from the
-- “employee” table.
select * from employees
order by joining_date desc
limit 2;

-- 4) Retrieve all the details of the 3 eldest male employees from the
-- “employee” table.
select * from employees 
order by joining_date asc
limit 3;

-- 5) Retrieve emp_no, first name and salary of 3 highest paid employees
-- from the “employee” table.
select emp_no,first_name,salary from employees
order by salary desc
limit 3;

-- 6) Retrieve all the details of 3 lowest paid employees who belongs to IT
-- department from the “employee” table.
select * from employees 
where department like 'IT'
order by salary asc
limit 3;

-- 7) Retrieve the details of the first three employees in the "employee"
-- table whose first name starts with the letter "J", sorted in
-- alphabetical order by their first names.
select * from employees
where first_name like 'j%'
order by first_name asc
limit 3;

-- --  Aggregate Functions
-- 1) Find the number of male employee as total_male from "employee"
-- table.
select count(gender) from employees
where gender = 'M';

-- 2) Write a SQL query to find the number of employees whose first name
-- starts with the letter ‘J’ from "employee" table.
select count(first_name) from employees
where first_name like 'j%';

-- 3) Find the total salary of employees whose employee numbers
-- (emp_no) are between 1010 and 1020 from "employee" table..
select sum(salary) from employees
where emp_no between 1010 and 1020;


-- 4) Write a SQL query to calculate the total annual salary of all
-- employees as annual_salary in the HR department from "employee"
-- table.
select sum(salary * 12) as annual_salary from employees
where department = "HR";


-- 5) Find the average salary of all employees as avg_salary from
-- "employee" table.
select avg(salary) as avg_salary from employees;

-- 6) Find the average salary of employees working in the IT department
-- from "employee" table.
select avg(salary) from employees
where department = 'IT';

-- 7) Write a SQL query to find the earliest joining date as
-- min_joining_date among all employees in the "employee" table.
select min(joining_date) from employees;

-- 8) Find the minimum salary of employees working in the Finance
-- department as min_salary from "employee" table.
select min(salary) from employees
where department = 'Finance';

-- 9) Find the maximum birth date among all employees from "employee"
-- table as max_dob.
select max(birth_date) from employees;

-- 10) What is the highest employee number (emp_no) in the "employee"
-- table
select max(emp_no) from employees;

-- --  GROUP BY
-- 1) Find the total salary expenditure categorized by gender from
-- employee table.
select gender, sum(salary) from employees
group by gender;

-- 2) Retrieve the average salary for each department as avg_salary from
-- the employee table and display the results ascending order of the
-- average salary.
select department, avg(salary) as avg_salary from employees
group by department
order by avg_salary asc;


-- 3) Find the minimum salary in each department as min_salary whose
-- department is not null from the employee table
select department, min(salary) as min_salary from employees
where department is not null
group by department;

-- 4) Find the average salary as average_salary and maximum salary as
-- max_salary for each department from the employee table.
select department, avg(salary) as avg_salary, max(salary) as max_salary from employees
group by department;

-- 5) Determine the number of employees as total_employees in each
-- department, sorted in descending order of the count from the
-- employee table.
select department, count(*) as total_employees from employees
group by department
order by total_employees  desc;

 -- Find the total salary for each department.
 select department, sum(salary) as total_salary from employees
 group by department;
 
--  Find the average salary for each gender.
select gender,avg(salary) as avg_salary from employees
group by gender;

-- Count the number of employees in each job_title.
select department,sum(emp_no) from employees
group by department;

-- Find the maximum salary in each department.
select department, max(salary) from employees
group by department;

-- Find the minimum joining date for each department.
select department,min(salary) from employees
group by department;

-- Find the total salary for each department where department is not NULL.
select department, sum(salary) as sum_salary from employees
where department is not null
group by department;

-- Count employees in each department having more than 3 employees.
select department, count(*) as total_employees from employees
group by department
having count(*)>3;

-- Find the average salary for each department sorted by average salary descending.
select department, avg(salary) as avg_salary from employees
group by department
order by avg_salary desc;

select department, avg(salary) as avg_salary from employees
where department is not null
group by department
order by avg_salary desc;

-- Find the number of employees for each gender in the IT department.
select department,gender from employees
where department = 'IT'
group by gender;

-- Find departments where the maximum salary is greater than 70,000.
select department, max(salary) from employees
group by department
having max(salary) > 70000;

-- Find departments where average salary is greater than 40,000.
select department,avg(salary) as avg_salary from employees
where salary > 40000
group by department;

SELECT department, AVG(salary) AS avg_salary
FROM employees
GROUP BY department
HAVING AVG(salary) > 40000;

-- Count employees in each department excluding NULL salaries.
select department,count(*) from employees
where salary is not null
group by department;

-- Find the second highest salary in each department.
select department,max(salary) from employees;

-- Find departments with at least one female employee.
select department from employees
where gender = 'F'
group by department;

-- Find total salary expenditure by department and gender.
SELECT department, gender, SUM(salary) AS total_salary
FROM employees
GROUP BY department, gender;


-- -- HAVING Clause
-- 1) Write a SQL query to count the number of duplicate first name as
-- duplicate_count in the employee table.
select first_name,count(first_name) as duplicate_count from employees
group by first_name
having count(first_name)  > 1;


-- 2) Find the departments with more than 5 employees as
-- total_employees from the employee table.
select department,count(*) as total_emp from employees
group by department
having total_emp > 5;

-- 3) Determine the department with an average salary greater than
-- 50000 as average_salary from the employee table.
select department,avg(salary) as average_salary from employees
where department is not null
group by department
having average_salary > 50000
order by department asc;

-- 4) Determine the department with at least 3 employees earning a salary
-- of 30000 or more total_employees from as the employee table.
select department, count(*) as total_employees from employees
where salary >=30000
group by department
having total_employees >=3;

-- 5) Find the departments with a maximum salary greater than 60000 as
-- max_salary from the employee table.
select department, max(salary) as max_salary from employees
group by department
having max_salary >60000;

-- 6) Find the department where the highest salary (as highest_salary) is
-- at least twice the lowest salary (as lowest_salary) in the employee
-- table.
select department,max(salary) as highest_salary, min(salary) as lowest_salary from employees
group by department
having highest_salary > 2 * lowest_salary;
-- 7) Determine the department with at least 5 employees (as
-- total_employees) where the total salary expense (as
-- total_salary_expense ) is greater than 100000 in the employee table.
select department,count(*) as total_employees,sum(salary) as total_salary_expense from employees
group by department 
having total_salary_expense > 100000 and total_employees >= 5;

-- 8) Determine the department where the average salary (as
-- average_salary) is within the range of 20000 to 50000 (inclusive) in
-- the employee table.
select department,avg(salary) as avg_salary from employees
group by department
having avg_salary between 20000 and 50000;


-- 9) Determine the departments with more than 4 employees (as
-- total_employees) where the difference between the maximum and
-- minimum salary is greater than 25000 (salary_difference) from the
-- employee table.
select department,count(*) as total_employees,(max(salary) - min(salary)) as salary_difference from employees
group by department
having salary_difference > 25000 and count(*) >4;




-- -- String Functions
-- 1) Write a query to get the details of the employees where the length of
-- the first name greater than or equal to 8.
select * from employees
where char_length(first_name)>8;

-- 2) Write a query to retrieve the output as shown below.
-- NOTE : emp_no must me less than or equal to 1010
select * from employees
where emp_no <= 1010;

-- 3) Retrieve emp_no ,first name and last name of employees in
-- uppercase.
select emp_no,upper(first_name),upper(last_name) from employees;

-- 4) Retrieve the month from the birth date for each employee as
-- “birth_month”.
select month(birth_date) as birth_month from employees;
-- 5) Display 2023 at place of 2020 in birth date of the employee and also
-- retrieve emp_no and first name from employee table
select emp_no,first_name,replace(birth_date, '2020','2023') as update_birth_date from employees; 

-- 6) Retrieve the first name and last name of employees with 'son' as the
-- last three characters of their last name.
select first_name,last_name from employees
where first_name like '%son' or last_name like '%son';

-- 7) Get emp_no of the employees and display department name in
-- reverse order.
select department,emp_no from employees
where department is not null
order by department desc;

-- 8) Write a query to get the details of the employees where the length of
-- the first name greater length of last name.
select * from employees
where char_length( first_name > last_name);

-- 9) Retrieve the first 4 character from the salary of each employee as
-- “new_salary”.
select emp_no,salary,left(cast(salary as char), 4) as new_salary from employees;

-- -- Numeric Functions

-- 1) Write a query to get all the details of the employees whose emp_no
-- is an even number the employee table.
select * from employees
where emp_no % 2 = 0;

-- 2) Get all details of the employees whose emp_no is a perfect square
-- from the employee table.
select * from employees
where sqrt(emp_no) = floor(sqrt(emp_no));

-- 3) Write an SQL query to find the average salary (rounded up to the
-- nearest integer) for each department as “avg_salary” and display the
-- department name along with the average salary
select ceil(avg(salary)) as avg_salary,department from employees
group by department;

-- 4) Write a SQL query to find new salary of the employee, calculated by
-- subtracting 50,000 from their current salary as “new_salary” and
-- return only positive values. Also fetch first name of the employee.
select abs((salary - 50000)) as new_salary,first_name from employees;

-- 5) Write a SQL query to calculate the result of raising the number 55 to
-- the power of 3 and the result should be displayed as "power".
select power(55,3) as Power ;

-- 6) Write a SQL query to find the smallest number from the given
-- numbers as “least_number”.
-- ➢ 200,23,0,987.5,32,-1
select min((200,23,0,987.5,32,-1)) as least_number;

-- 7) Write a SQL query to find the largest number from the given numbers
-- as “highest_number”.
-- ➢ 200,23,0,987.5,32,-1
select max((200,23,0,987.5,32,-1)) as highest_number;
select greatest(200,23,0,987.5,32,-1) as highest_number;

-- -- Date & Time Functions

-- 1) Retrieve all employees who joined the company in the year 2021.
select * from employees
where year = 2021;

-- 2) Get emp_no, first name and joining date from employee table. Also
-- calculate the number of days between the joining date and the
-- current date for each employee as “day_worked”.
select emp_no,first_name,joining_date,datediff(curdate(),joining_date) as day_worked from employees;

SELECT 
    emp_no,
    first_name,
    joining_date,
    DATEDIFF(CURDATE(), joining_date) AS day_worked
FROM employees
WHERE joining_date <= CURDATE();

-- 3) Retrieve all the employees who joined the company in the month of June.
select * from employees
where month(joining_date) = 6;

-- 4) Display the first name of the employees who were hired in the last 1
-- Year.
select first_name,joining_date from employees
where joining_date < date_sub(current_date(), interval 1 year);

-- 5) Calculate the total number of employees hired in each year from the
-- employee table.
SELECT 
    YEAR(joining_date) AS joining_year,
    COUNT(*) AS total_employees
FROM employees
GROUP BY YEAR(joining_date)
ORDER BY joining_year;


-- 6) Find the employees who have been with the company for more than 4 years.

select emp_no,
       first_name,
       last_name,
       joining_date,
       timestampdiff(YEAR, joining_date, CURDATE()) as experience_years
FROM employees
WHERE TIMESTAMPDIFF(YEAR, joining_date, CURDATE()) > 4;


-- 7) Calculate the total salary expenditure for each month in the year 2021.
select year(joining_date) as year_join, month(joining_date) as month_join,
sum(salary) as total_salary from employees
where year(joining_date) = 2021
GROUP BY year(joining_date), month(joining_date)
ORDER BY month(joining_date);

-- Basic

-- Display today’s date using MySQL.
select current_date() as curr_date;

-- Display current date and time.
select now() as cur_date_time;

-- Extract year from joining_date.
select year(joining_date) from employees;

-- Extract month from joining_date.
select month(joining_date) from employees;

select monthname(joining_date) from employees;

-- Display day name from joining_date.
select dayname(joining_date) from employees;

-- 🔹 Filtering
-- Retrieve employees who joined in the year 2022.
select * from employees
where year(joining_date) = '2022';

-- Retrieve employees who joined in the month of June.
select * from employees
where month(joining_date)= 6;

-- Retrieve employees who joined in the last 30 days.
select * from employees
where joining_date >= date_sub(curdate(),interval 30 day);

SELECT *
FROM employees
WHERE DATEDIFF(CURDATE(), joining_date) <= 30;


-- Retrieve employees who joined in the last 6 months.
select * from employees
where joining_date >= date_sub(curdate(),interval 6 month);

-- Retrieve employees who joined in the last 1 year.
select * from employees
where joining_date >  date_sub(curdate(),interval 1 year);

select joining_date from employees ;

-- 🔹 Difference / Experience
-- Calculate total number of days worked by each employee.
select emp_no,first_name,last_name,joining_date, 
datediff(curdate(),joining_date) as total_days 
from employees;

select emp_no from employees;

-- Calculate experience of each employee in years.
select emp_no,first_name,last_name,joining_date, 
floor(datediff(curdate(),joining_date)/365) as experience_year 
from employees;

SELECT 
    emp_no,
    first_name,
    joining_date,
    TIMESTAMPDIFF(YEAR, joining_date, CURDATE()) AS experience_years
FROM employees;


-- Calculate experience of each employee in months.
select emp_no,first_name,last_name,joining_date,
timestampdiff(month,joining_date,curdate()) as experience_month
from employees;

-- Retrieve employees with more than 5 years of experience.
select emp_no,first_name,last_name,joining_date,
	timestampdiff(year,joining_date,curdate()) as experience_years
from employees
where timestampdiff(year,joining_date,curdate())>5;

-- Retrieve employees with less than 2 years of experience.
select emp_no,first_name,last_name,joining_date,
	timestampdiff(year,joining_date,curdate()) as experience_years
from employees
where timestampdiff(year,joining_date,curdate())<2;


-- 🔹 Date Manipulation

-- Display the date after 1 year from today.
select date_add(curdate(),interval 1 year) as date_after_1Year;

-- Display the date before 3 months from today.
select date_sub(curdate(),interval 3 month) as date_before_3month;


-- Display the last date of the current month.

select last_day(curdate()); 

-- Display the first date of the current month.
select first_day(curdate());

select date_format(curdate(),'%Y-%m-01') as first_date_of_current_month;

SELECT DATE_SUB(CURDATE(), INTERVAL DAY(CURDATE()) - 1 DAY) as first_date_of_current_month;


-- Add 15 days to joining_date.
select date_add(joining_date, interval 15 day) from employees;

-- 🔹 Formatting & Names

-- Display joining_date in DD-MM-YYYY format.
select date_format(joining_date,('%d-%m-%Y')) from employees;


-- Display month name from joining_date.
select date_format(joining_date,('%M')) from employees;

-- Display day name from joining_date.
select dayname(joining_date) from employees;

-- Display joining year and month separately.
select dayname(joining_date),monthname(joining_date) from employees;


-- 🔹 Advanced / Tricky

-- Retrieve employees who joined between two given dates.
select * from employees
where joining_date between '2020-01-01' and '2022-12-31';


-- Retrieve employees who joined on a Monday.
select * from employees
where dayname(joining_date) = 'Monday';

-- Count employees hired in each year.
select year(joining_date) as joining_year ,
count(*) as total_emp from employees
group by year(joining_date)
order by joining_year;


-- Count employees hired in each month.
select month(joining_date) as join_month,
count(*) as total_emp from employees
group by month(joining_date)
order by join_month;

-- Retrieve employees whose birthday is today.
select * from employees
where month(birth_date) = month(curdate())
and day(birth_date) = day(curdate());

-- Retrieve employees who joined on the last day of any month.
select * from employees
where joining_date = last_day(joining_date);


-- 8) Retrieve emp_no, first name, joining date from employee table who
-- has work experience less than 3 years in the company.
select emp_no,first_name,joining_date from employees
where timestampdiff(year,curdate(),joining_date) < 3;

-- 9) Change the format of current date into this (May 26, 2023) format as
-- formatted_date.
select date_format(curdate(),'%m-%d-%Y');

-- 10)Change the format of current date into this (Friday, May 26, 2023)
-- format as formatted_date.
select date_format(curdate(),'%W-%D-%m-%Y');

-- 11)Change the format of current date into this (YYYY/MM/DD) format.
select date_format(curdate(),'%Y-%m-%d');

-- 12)Display current time in 12-hour format with AM/PM inside
-- parenthesis (hh:mi:ss (AM/PM)) as formatted_time. Example -
-- 07:53:46 (PM).
select date_format(now(),'%h:%i:%s (%p)') asformatted_time;


-- 13)Display current time in 24-hour format without seconds (HH:MM) as
-- formatted_time.
select date_format(now(),'%H:%m') as formatted_time;

-- 14)Display the current timestamp with the day of the week, month, day,
-- year, and time in the format Day, Month DD, YYYY HH:MM:SS as
-- formatted_timestamp. Example- May 26, 2023 19:58:19 PM
select date_format(now(),'%M %d %Y %H:%m:%s (%p)') as formatted_timestamp;



-- -- SET Operator


-- 1) Write an SQL query to retrieve all the products from both tables
-- where the quantity sold is greater than 5 in January and February.
select prod_id, prod_name, quantity
from product_jan
where quantity > 5

union

select prod_id, prod_name, quantity
from product_feb
where quantity > 5;


-- 2) Write an SQL query to retrieve the common records from the two
-- tables, i.e., the products that were sold in both January and February.
select * from product_jan as j
inner join product_feb as f
on j.prod_name=f.prod_name;

-- 3) Write an SQL query to find the common product names that were
-- sold in both January and February, along with their respective
-- quantities, prices, and total sales.
select j.prod_name,
    j.quantity AS jan_quantity,
    j.price AS jan_price,
    (j.quantity * j.price) AS jan_total_sales,
    f.quantity AS feb_quantity,
    f.price AS feb_price,
    (f.quantity * f.price) AS feb_total_sales 
from product_jan as j
inner join product_feb as f
on j.prod_name=f.prod_name;


-- 4) Write an SQL query to retrieve the products that were sold in January for price less than 30 but were not sold in February.
select j.prod_id,
    j.prod_name,
    j.price,
    j.quantity from product_jan as j
left join product_feb as f
on j.prod_name=f.prod_name
where j.price < 30;
-- and f.prod_name is null;

-- 5) Write an SQL query to retrieve the details of products sold in either
-- January or February, with a price between 10 and 50. The query
-- should return all columns from the matching rows in both tables.
SELECT *
FROM product_jan
WHERE price BETWEEN 10 AND 50

UNION ALL

SELECT *
FROM product_feb
WHERE price BETWEEN 10 AND 50;



-- 6) Write an SQL query to retrieve the total sales for each month and
-- display the results as a union of two rows, where the first row
-- represents the total sales for January and the second row represents
-- the total sales for February. The column names should be "Month"
-- for the month name and "total_sales" for the sum of prices.
SELECT 
    'January' AS Month,
    SUM(price) AS total_sales
FROM product_jan

UNION ALL

SELECT 
    'February' AS Month,
    SUM(price) AS total_sales
FROM product_feb;



-- -- Inner & Natural Join
use college;


-- Display student name and marks using INNER JOIN.
select name,marks from student as s
inner join marks as m
on s.stud_id=m.stud_id;

use company;

-- Retrieve all employees with their department names.
select emp_no,first_name,last_name,department from employees e
left join department d
on e.dept_id = d.dept_id
order by e.emp_no;

select emp_no,first_name,last_name,department from employees e
inner join department d
on e.dept_id = d.dept_id
order by e.emp_no;

SELECT emp_no, first_name, last_name, department
FROM employees;


-- Display all students even if they don’t have marks.


-- Display all marks even if the student record is missing.

-- Retrieve only those employees who have a department assigned.
select emp_no,first_name,last_name,department from employees as e
inner join department as d
on e.dept_id = d.dept_id;



-- 🔹 LEFT / RIGHT JOIN

-- Retrieve employees who do not belong to any department.

-- Retrieve students who do not have marks.

-- Retrieve departments with no employees.

-- Retrieve employees whose manager details are missing.

-- Retrieve customers who have never placed an order.

-- 🔹 INNER vs OUTER Logic

-- Retrieve employees who have placed at least one order.

-- Retrieve employees who have never placed any order.

-- Retrieve products that were never sold.

-- Retrieve orders that do not have a matching customer.

-- Retrieve records present in both tables only.

-- 🔹 SELF JOIN

-- Display employee name and their manager name.

-- Retrieve employees who report to the same manager.

-- Retrieve employees who do not have a manager.

-- Retrieve managers who have more than 3 employees reporting to them.

-- Retrieve employees earning more salary than their manager.

-- 🔹 UNION / ANTI JOIN

-- Retrieve employees working in IT or HR department.

-- Retrieve students present only in the student table but not in marks table.

-- Retrieve records present only in one table (not in both).

-- Retrieve customers who placed orders in 2023 or 2024.

-- Retrieve employees present in both current and backup tables.

-- 🔹 CROSS JOIN

-- Generate all possible combinations of students and subjects.

-- Generate all possible combinations of colors and sizes.

-- Generate a timetable using days and time slots.

-- Generate all possible employee and shift combinations.

-- Generate test data using cross join.

-- 1) Write SQL query to retrieve the product ID, product name, and
-- vendor name from the "Products" table and "Vendors" table, sorted
-- in ascending order by product ID?

-- 2) Write SQL query to retrieve the product ID, product name, vendor
-- name, and vendor country for products sold by vendors in the USA,
-- sorted by product ID?

-- 3) Write SQL query to retrieve the product ID, product name, vendor
-- name, and product price from the "Products" table, joined with the
-- "Vendors" table, where the product price is less than 5, and the
-- results are sorted by the product ID? (Use Natural Join)
-- Questions

-- 4) Write SQL query to retrieve the product ID, vendor ID, and vendor
-- city for all products, sorted by the vendor ID?

-- 5) Write SQL query to retrieve vendor name and calculates the total
-- amount of products sold by each vendor as 'total_amount'. Sorts the
-- results in ascending order based on the total amount?
-- Expected Output

-- 6) Write SQL query to retrieve vendor name and calculate total amount
-- including 5% GST for each vendors products as
-- total_amount_GST_5 ? Can you provide the result in ascending
-- order based on the total amount?

-- 7) Write SQL query to retrieve the product ID, vendor ID, product name,
-- vendor name, and product price from the "Products" table, joined
-- with the "vendors" table, where the vendor ID ends with '01' and the
-- product price is greater than 4



-- -- UPDATE Command


-- 1) Increase the price of all products by 10%.
-- 2) Set the price of all products with a quantity less than 10 to 5.99.
-- 3) Double the price of products with a quantity between 15 and 50.
-- 4) Update the product name for a specific product with product_id
-- 'RGAN01' to a new name, “Barbie Doll” and also update price to 6.99.
-- 5) Increase the price by 5% for products with a name containing the
-- word “toy”
-- Questions
-- 6) Add a prefix "SALE: " to the beginning of the product name for all
-- products.
-- 7) Decrease the stock quantity by 1 for products with quantity more
-- than 10.
-- 8) Update the quantity of products to NULL with price more than 9. 

-- -- ALTER Command



-- 1) Add a new column named “description” of type VARCHAR(255) to an
-- existing table named products?
-- 2) In products table rename “prod_id” column name to “product_id”.
-- 3) How can you modify the data type of the “prod_name” column from
-- char to varchar(25) in the products table?
-- 4) Add a constraint to the products table, ensuring that the quantity
-- column contain values less than 10.
-- 5) Delete a column named “quantity” from the products table.
-- Questions
-- 6) Suppose you have a table named products with a column named
-- price. How do you set a default value of '20' for the price column?
-- 7) Increase the maximum length of product_id column from 10 to 15.
-- 8) Rename “products” table to “product_details”.

-- -- DELETE | DROP | TRUNCATE

-- 1) Delete employees hired after '2022-01-01'.
-- 2) Delete employees whose birth date is in the year 2000 or
-- later
-- 3) Delete employees with a NULL salary.
-- 4) Delete employees who are part of the "IT" department and
-- joined before '2020-01-01'.
-- 5) Delete employees with a birth date in January.
-- SQL Practice Questions
-- DELETE | DROP | TRUNACT
-- 6) Delete the employee with the highest salary.
-- 7) Delete the oldest employee in the "HR" department
-- 8) Truncate employee table.
-- 9) Drop the employee table.
