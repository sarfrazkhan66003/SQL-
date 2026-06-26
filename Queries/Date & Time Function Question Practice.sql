create database compani;
use compani;

CREATE TABLE employees (
    emp_no INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    joining_date DATE,
    salary INT
);

INSERT INTO employees VALUES
(1001,'Rahul','Sharma','2021-06-15',25000),
(1002,'Aman','Verma','2022-06-10',30000),
(1003,'Neha','Singh','2023-01-05',40000),
(1004,'Priya','Gupta','2023-02-18',NULL),
(1005,'Rohit','Kumar','2022-12-25',28000),
(1006,'Anjali','Mehta','2021-06-20',35000),
(1007,'Suresh','Patel','2020-08-14',45000),
(1008,'Kiran','Nair','2023-06-01',32000),
(1009,'Vikas','Yadav','2022-06-30',27000),
(1010,'Pooja','Malhotra','2021-01-11',NULL),
(1011,'Arjun','Kapoor','2019-11-05',50000),
(1012,'Simran','Kaur','2023-07-09',38000),
(1013,'Deepak','Joshi','2020-03-22',29000),
(1014,'Nitin','Agarwal','2022-05-17',41000),
(1015,'Sneha','Bansal','2021-09-30',36000);

INSERT INTO employees VALUES
(1016, 'Adnan', 'Shaikh','2026-01-31', 50000),
(1017, 'Aman', 'Verma','2025-08-12',62000),
(1018, 'Pooja', 'Sharma','2025-09-05', 58000),
(1019, 'Rohit', 'Singh','2025-10-18', 71000),
(1020, 'Neha', 'Gupta','2025-11-22',  54000),
(1021, 'Arjun', 'Mehta','2026-01-10',68000),
(1022, 'Musarrat', 'Rabani','2025-12-01', 50000),
(1023, 'Kaiser', 'Khan','2025-01-31',  65000);


-- 🟢 BASIC LEVEL (1–7)

-- Display today’s date using MySQL.
select curdate() as cur_date;

-- Display current date and time.
select now() as date_time;

-- Extract year from joining_date.
select year(joining_date) from employees;

-- Extract month from joining_date.
select month(joining_date) from employees;

-- Display day name from joining_date.
select dayname(joining_date) from employees;

-- Current date aur current time show karo.
select now() as cur_date_time;

-- employees table se sirf joining_date column select karo.
select joining_date from employees;

-- Un employees ko select karo jinki joining date ‘2023-01-01’ hai.
select * from employees
where joining_date = '2023-01-01';

-- Joining date se sirf year extract karo.
select year(joining_date) from employees;

-- Joining date se month name nikalo.
select month(joining_date) from employees;

-- Aaj ki date se 10 din baad ki date nikalo.
SELECT DATE_ADD(CURDATE(), INTERVAL 10 DAY) AS date_after_10_days;


-- Aaj ki date se 7 din pehle ki date nikalo.
select date_sub(curdate(),interval 7 day) as day_before_7_days;

-- 🟡 MEDIUM LEVEL (8–14)

-- Un employees ko select karo jinki joining date June 2022 me hai.
select * from employees
where joining_date between '2022-06-01' AND '2022-06-30';

-- Last 30 days me join hue employees ko nikalo.
select * from employees
where joining_date >= date_sub(curdate(),interval 30 day);

-- Joining date aur aaj ki date ke beech kitne din ka difference hai, calculate karo.
select datediff(joining_date,'2026-02-01')  as diff_date_to_Joing from employees;

-- Har year me kitne employees join hue, count karo.
select year(joining_date) as joining_year , count(*) as total_employees from employees
group by year(joining_date)
order by joining_year;

-- Joining date ko DD-MM-YYYY format me display karo.
select date_format(joining_date,'%d-%m-%y') as join_fromat from employees;

-- Un employees ko nikalo jinki joining date 2021 ya 2022 me hai.
select * from employees
where joining_date between '2021-01-01' AND '2022-01-31';


-- Har month me kitne employees join hue (year ke saath).
SELECT 
    YEAR(joining_date)  AS joining_year,
    MONTH(joining_date) AS joining_month,
    COUNT(*) AS total_employees
FROM employees
GROUP BY 
    YEAR(joining_date),
    MONTH(joining_date)
ORDER BY 
    joining_year,
    joining_month;


-- 🔴 ADVANCED LEVEL (15–20) 🔥

-- Un employees ko nikalo jo last 6 months se join nahi hue (churn-type logic).
select emp_no,first_name,last_name,joining_date,date_sub(curdate(),interval 6 month) from employees;

select emp_no,first_name,last_name,joining_date from employees
where joining_date < date_sub(curdate(), interval 6 month);

-- Joining date ke basis pe employees ko experience (years) calculate karke dikhao.
select emp_no,first_name,last_name,joining_date,
timestampdiff(year,joining_date,curdate()) as experience_year from employees;

-- Har employee ke liye next appraisal date nikalo (joining_date + 1 year).
select emp_no,first_name,last_name,joining_date, date_add(joining_date, interval 1 year) from employees;

-- Sirf un employees ko nikalo jinki joining date weekend (Saturday/Sunday) thi.

-- Current month ke first day aur last day nikalo.

-- Har year ke top 3 months jisme sabse zyada employees join hue.;




-- 🔹 Filtering

-- Retrieve employees who joined in the year 2022.
select * from employees
where year(joining_date) = '2022';

-- Retrieve employees who joined in the month of June.
select * from employees
where month(joining_date) = 'June';

-- Retrieve employees who joined in the last 30 days.
select * from employees
where joining_date >= date_sub(curdate(),interval 30 day);

-- Retrieve employees who joined in the last 6 months.

select * from employees
where joining_date >= date_sub(curdate(),interval 6 month);

-- Retrieve employees who joined in the last 1 year.
select * from employees
where joining_date >= date_sub(curdate(),interval 1 year);


-- 🔹 Difference / Experience

-- Calculate total number of days worked by each employee.
select emp_no,first_name,last_name,joining_date, 
datediff(curdate(),joining_date) as total_days 
from employees;


-- Calculate experience of each employee in years.
select emp_no,first_name,last_name,joining_date, 
floor(datediff(curdate(),joining_date)/365) as experience_year 
from employees;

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
select date_sub(curdate(),interval 3 month) as date_after_3month;


-- Display the last date of the current month.
select last_day(curdate());

-- Display the first date of the current month.
select date_format(curdate(),'%Y-%m-01') as first_date_of_current_month;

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
where month(birth_date) = month(curdate()) and day(birth_date) = day(curdate());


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
select date_format(curdate(),'%Y/%M/%d');

-- 12)Display current time in 12-hour format with AM/PM inside
-- parenthesis (hh:mi:ss (AM/PM)) as formatted_time. Example -
-- 07:53:46 (PM).
select date_format(now(),'%h:%m:%s (%p)') as formatted_time;

-- 13)Display current time in 24-hour format without seconds (HH:MM) as
-- formatted_time.
select date_format(now(),'%H:%m') as formatted_time;

-- 14)Display the current timestamp with the day of the week, month, day,
-- year, and time in the format Day, Month DD, YYYY HH:MM:SS as
-- formatted_timestamp. Example- May 26, 2023 19:58:19 PM
select date_format(now(),'%M %d %Y %H:%m:%s (%p)') as formatted_timestamp;

