
-- SQL Joins Test Script
create database companies1;
use companies1;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    dept_id INT,
    salary INT,
    manager_id INT
);


create table department(
dept_id int primary key,
dept_name varchar (50),
location varchar (50) 
);

INSERT INTO employees (emp_id, emp_name, dept_id, salary, manager_id)
VALUES
(1, 'Rahul', 10, 50000, 3),
(2, 'Priya', 20, 60000, 3),
(3, 'Aman', 10, 80000, NULL),
(4, 'Neha', 30, 45000, 5),
(5, 'Arjun', 30, 90000, NULL),
(6, 'Isha', NULL, 40000, NULL);

insert into department
(dept_id,dept_name,location)
values
(1,"sales","mumbai"),
(2,"marketing","siwan"),
(7,"hr","Sitamarhi"),
(6,"it","up"),
(5,"it","bhopal"),
(3,"finance","delhi");

select * from employees;
select * from department;

-- SHow all employees,even those who are not assigned to any department.
select * from department as d
left join employees as e
on e.emp_id = d.dept_id;

select * from employees as e
left join department as d
on e.emp_id = d.dept_id;

-- Display all employees with their department names.
select * from employees as e
inner join department as d
on e.emp_id = d.dept_id;

-- List all departments and the employees working in then including departments that currently have no employees.
select * from department as d
left join employees as e
on d.dept_id = e.dept_id
order by d.dept_id;

-- Display all employees and all departments even if they donot match.
select * from employees as e 
left join department as d 
on e.emp_id = d.dept_id
union
select * from employees as e 
right join department as d 
on e.emp_id = d.dept_id;

-- Show each employees name department name and location together.
select e.emp_name, d.dept_name, d.location from employees as e
inner join department as d
on e.emp_id = d.dept_id;

-- Find departments that donot have any employees .
select d.dept_id, d.dept_name, d.location from department as d
left join employees as e
on d.dept_id = e.dept_id
where e.dept_id is null;

-- Show the total salary paid to employees in each department.
SELECT 
    d.dept_id,
    d.dept_name,
    SUM(e.salary) AS total_salary
FROM 
    department AS d
INNER JOIN 
    employees AS e
ON 
    d.dept_id = e.dept_id
GROUP BY 
    d.dept_id, d.dept_name;

-- List the average salary for every department,including those that have zero employees.
SELECT 
    d.dept_id,
    d.dept_name,
    COALESCE(AVG(e.salary), 0) AS avg_salary
FROM 
    department AS d
LEFT JOIN 
    employees AS e
ON 
    d.dept_id = e.dept_id
GROUP BY 
    d.dept_id, d.dept_name;

-- Display employees name who work in department located in 'mumbai'.
SELECT e.emp_name
FROM employees AS e
INNER JOIN department AS d
ON e.dept_id = d.dept_id
WHERE d.location = 'Mumbai';

-- Combine every employees with every department to generate all possible pairs.
select e.emp_name, d.dept_name from employees as e
cross join department as d;

-- Dispplay all employees along with thier department names including those who do not belong to any department.
select * from employees as e  
left join department as d 
on e.dept_id = d.dept_id;

-- Show all names of departments that have currently have no employees.
select * from department as d
left join employees as e
on d.dept_id = e.dept_id
where e.dept_id is null;

-- list all employees and their managers names(from the same table)
select e.emp_id, e.emp_name, m.emp_name as manager_name from employees as e
left join employees as m
on e.manager_id = m.emp_id;

-- Display each department's name and the average salary of its employees include departments with no employees.
select d.dept_name,
avg(e.salary) as average_salary from department as d
left join employees as e
on d.dept_id = e.dept_id
group by e.emp_id, d.dept_name;

SELECT 
    d.dept_name,
    COALESCE(AVG(e.salary), 0) AS average_salary
FROM 
    department AS d
LEFT JOIN 
    employees AS e
ON 
    d.dept_id = e.dept_id
GROUP BY 
    d.dept_name;

-- Show all employees department pairs where the department name start with 'f'
select e.emp_name, d.dept_name from employees as e 
cross join department as d
where d.dept_name like 'f%';

select * from employees 
cross join department as d
where d.dept_name like 'f%';

-- Find all employees who earn more than their managers.
select e.emp_name, e.salary, m.emp_name as manager_name, m.salary as manager_salary from employees as e
inner join employees as m
on e.manager_id = m.emp_id
where e.salary > m.salary;

select e.emp_id, e.emp_name,m.emp_name as manager_name from employees as e 
join employees as m
on e.manager_id = m.emp_id
where e.salary > m.salary;

-- List all employees along with department names, but for employees without a department, show 'No department'.
select e.emp_name,
coalesce (d.dept_name, 'No department') as department_name from employees as e
left join department as d
on e.dept_id = d.dept_id;

-- Display all departments and the total number of employees in each department even if the count is zero.
select d.dept_name,
count(e.emp_id) as total_employees from department as d
left join employees as e
on d.dept_id = e.dept_id
group by d.dept_name;

-- show a list of all employees and departments, such that even if employees doesnot have employees they still appears in the result.
select * from employees as e
right join department as d
on e.dept_id = d.dept_id;


SELECT * 
FROM employees AS e
LEFT JOIN department AS d 
ON e.dept_id = d.dept_id

UNION

SELECT * 
FROM employees AS e
RIGHT JOIN department AS d 
ON e.dept_id = d.dept_id;

-- Find the department names where the highest paid employees work.
select d.dept_name from department as d
inner join employees as e
on e.dept_id = d.dept_id
where e.salary = (select max(salary) from employees);

-- Display the names o employees who work in the same department as 'Rahul' but exclude Rahul himself.
select emp_name from employees as e 
where dept_id =(select dept_id from employees where emp_name ='Rahul')
and emp_name != 'Rahul';

-- Show each employees name, their manager name and their manager department name.
SELECT 
    e.emp_name AS employee_name,
    m.emp_name AS manager_name,
    d.dept_name AS manager_dept_name
FROM 
    employees AS e
LEFT JOIN 
    employees AS m 
    ON e.manager_id = m.emp_id        -- link employee to their manager
LEFT JOIN 
    department AS d 
    ON m.dept_id = d.dept_id;      -- get manager’s department

-- Find all employees who do not have a department and do not have a manager.
select emp_id, emp_name,dept_id, manager_id from employees
where dept_id is NULL
and manager_id is NULL;

-- With join 
select e.emp_id, e.emp_name from employees as e 
left join department as d 
on e.dept_id = d.dept_id
left join employees as m
on e.manager_id = m.emp_id
where d.dept_id is null
and m.emp_id is null;

-- Display the department name and the total salary of paid to employees in each department, Include departments with no employees.
select d.dept_name,
coalesce (sum(e.salary),0) as total_salary from department as d
left join employees as e
on d.dept_id = e.dept_id
group by d.dept_name;

-- List all employees along with their department names and manager names. if any of these details are missing (department or manager), still include the employees in the result.
SELECT 
    e.emp_name AS employee_name,
    d.dept_name AS department_name,
    m.emp_name AS manager_name
FROM 
    employees AS e
LEFT JOIN 
    department AS d
    ON e.dept_id = d.dept_id
LEFT JOIN 
    employees AS m
    ON e.manager_id = m.emp_id;

-- Display the department name and the heighest salary in each department, Include departments with no employees(show 0 or null for salary).
select d.dept_name,
coalesce (max(e.salary),0) as highest_salary from department as d
left join employees as e
on d.dept_id = e.dept_id
group by d.dept_name;

-- Show all employees names and department name, where the department name contains the letter 'a' (case insensitive).
select emp_name, dept_name from employees as e 
join department as d
on e.dept_id = d.dept_id
where lower(e.emp_name) like '%a%';

-- Find the name of managers who manage at least one employees.
select m.emp_name as manger_name from employees as e 
join employees as m 
on e.manager_id = m.emp_id;

-- Display all employees and their department but sort the result so that employees without a department appear at the top.
select e.emp_name,
COALESCE(d.dept_name, 'No department') as department_name from employees as e
left join department as d
on e.dept_id = d.dept_id
order by d.dept_name is not null, d.dept_name;

-- Find the names of employees whose manager works in a different department than the do.
select e.emp_name,e.dept_id,m.emp_id,m.dept_id as manger_depart from employees as e
join employees as m 
on e.manager_id = m.emp_id
where e.dept_id != m.dept_id;

-- Display the department name and the number of employees earning more than 50000 in that department. Include departments even if more qualify.
select d.dept_name,
count(e.emp_id) as num_emp from department as d
left join employees as e 
on d.dept_id = e.dept_id
and e.salary > 50000
group by d.dept_name;
