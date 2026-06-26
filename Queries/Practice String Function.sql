CREATE DATABASE string_practice;
USE string_practice;

CREATE TABLE students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    city VARCHAR(50),
    email VARCHAR(100)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_name VARCHAR(50),
    department VARCHAR(30),
    date_of_birth DATE,
    joining_date DATE,
    salary INT,
    created_at DATETIME
);

INSERT INTO employees 
(employee_name, department, date_of_birth, joining_date, salary, created_at) 
VALUES
('RAHUL', 'Bhopal', '2002-03-15', '2024-01-10', 78000, '2024-01-10 10:30:00'),
('AMIT', 'Indore', '2000-07-22', '2023-12-01', 85000, '2023-12-01 09:15:00'),
('SURAJ', 'Bhopal', '1999-11-05', '2022-06-20', 65000, '2022-06-20 14:45:00'),
('ANJALI', 'Delhi', '2001-02-18', '2024-02-01', 92000, '2024-02-01 11:00:00'),
('ROHIT', 'Indore', '1998-08-30', '2021-03-15', 55000, '2021-03-15 16:20:00'),
('KARAN', 'Mumbai', '2003-05-10', '2024-03-01', 40000, '2024-03-01 12:10:00'),
('SNEHA', 'Delhi', '2000-12-25', '2023-01-05', 88000, '2023-01-05 08:55:00'),
('ARJUN', 'Bhopal', '1997-09-14', '2020-07-12', 72000, '2020-07-12 17:30:00'),
('SARFRAZ KHAN', 'Indore', '1999-06-12', '2024-04-01', 75000, '2024-04-01 09:30:00'),
('RABANI', 'Bhopal', '2001-09-20', '2024-04-15', 68000, '2024-04-15 10:15:00');


INSERT INTO students (name, city, email) VALUES
('Aarav', 'Bhopal', 'aarav@gmail.com'),
('Sarfaraj', 'Indore', 'sarfaraj@yahoo.com'),
('Naman', 'Bhopal', 'naman@gmail.com'),
('Ritika', 'Delhi', 'ritika@outlook.com'),
('Sanjay', 'Indore', 'sanjay@gmail.com'),
('Karan', 'Ujjain', 'karan@gmail.com'),
(' Arjun ', 'Bhopal', 'arjun@gmail.com'),
('Neeraj', 'Gwalior', 'neeraj@yahoo.com'),
('Madam', 'Indore', 'madam@gmail.com'),
('Farhan', 'Bhopal', 'farhan@gmail.com'),
('Raj', 'Delhi', 'raj@gmail.com'),
('Amitabh', 'Indore', 'amitabh@yahoo.com'),
('Sujal', 'Ujjain', 'sujal@gmail.com'),
('Anita', 'Bhopal', 'anita@gmail.com'),
('Rohit', 'Indore', 'rohit@gmail.com');

select * from employees;

SELECT * FROM students;

-- string Function

-- EASY LEVEL 
-- Display all student names in uppercase.
select upper (name) from  students;

-- Display all student names in lowercase.
select lower(name) from students;

-- Display the length of each student’s name.
select name, char_length(name) as char_len from students;

-- Display names that have more than 5 characters.
select * from students
where char_length(name) > 5;

-- Display students whose name starts with ‘A’.
select * from students
where name like 'A%';

-- Display students whose name ends with ‘n’.
select * from students
where name like '%A';

-- Display students whose name contains ‘ar’.
select * from students
where name like "%ar%";

-- Display first 3 characters of each student’s name.
select name, left(name,3) from students;

-- Display last 2 characters of each student’s name.
select name, right(name,2) from students;

-- Display names after removing extra spaces.
select name, trim(name) from students;

-- MEDIUM LEVEL (10 Questions)

-- Display students whose name length is between 5 and 8 characters.
select name from students
where char_length(name) between 5 and 8;

-- Display students whose name starts with S and ends with j.
select name from students
where name like 'S%'and name like "%j";

-- Display students whose 2nd to 4th characters are ar.
SELECT name
FROM students
WHERE SUBSTRING(TRIM(name), 2, 3) LIKE '%ar%';

-- Display student names in the format: NAME - CITY.
select concat(name,' ',city) as combine_nam_city from students;

-- Replace all occurrences of ‘a’ with ‘@’ in student names.
select replace(name,'a','@') from students;

-- Display students whose email is from gmail.com.
select name,email from students
where right(email,9) = "gmail.com";

-- Display students whose name has exactly 6 characters.
select name from students
where char_length(trim(name)) = 6;

-- Display students whose name does not start with a vowel.
SELECT name
FROM students
WHERE trim(name) NOT LIKE 'A%'
  AND trim(name) NOT LIKE 'E%'
  AND trim(name) not LIKE 'I%'
  AND trim(name) NOT LIKE 'O%'
  AND trim(name) NOT LIKE 'U%';

-- Display students whose city name contains ‘ho’.
select city from students
where city like '%ho%';

-- Display student names after reversing them.
select name, reverse(name) as rev_name from students;

-- HARD LEVEL (10 Questions)

-- Display students whose name is a palindrome.
select lower(name) ,reverse(lower(name)) from students
where lower(name) = reverse(lower(name));

-- Display students whose name length is same as their city name length.
select name ,city from students
where char_length(name) = char_length(city);
-- Display students whose first and last characters of name are same.
select name from students
where left(trim(name),1) = right(name,1);


-- Display students whose name starts with a vowel and length > 5.
SELECT name
FROM students
WHERE (
       name LIKE 'A%' OR
       name LIKE 'E%' OR
       name LIKE 'I%' OR
       name LIKE 'O%' OR
       name LIKE 'U%'
      )
  AND CHAR_LENGTH(name) > 5;


-- Display students whose middle 3 characters are far.
select name from students
where name like "%far%";

-- Display students whose name contains only 5 characters and ends with ‘a’.
select name from students
where char_length(name) = 5
and right(name,1) = "a";

-- Display students whose name after reversing starts with ‘A’.
select name,reverse(name) from students
where left(reverse(name),1) = "a";


-- Display students whose email username (before @) length is greater than 6.
SELECT email
FROM students
WHERE CHAR_LENGTH(SUBSTRING_INDEX(email, '@', 1)) > 6;

SELECT email
FROM students
WHERE email LIKE '_______%@%';



-- Display students whose name contains ‘ra’ but not "ar"
select name from students
where name like "%ra%"and
      name not like "%ar%";

-- Display students whose name remains same after TRIM and UPPER.
select name from students 
where name =trim(name) 
and name =upper(name);

SELECT name
FROM students
WHERE name = UPPER(TRIM(name));

-- Date & Time Function

-- EASY LEVEL (1–10)

-- Display today’s date.
select curdate();

-- Display the current date and time.
select now();

-- Add 5 days to today’s date.
select date_add(curdate(),interval 5 Day);

-- Subtract 10 days from today’s date.
select date_sub(curdate(),interval 10 Day);

-- Add 1 month to today’s date.
select date_add(curdate(), interval 1 month);

-- Subtract 1 year from today’s date.
select date_sub(curdate(),interval 1 year);

-- Display yesterday’s date.
select date_sub(curdate(),interval 1 Day);

-- Display tomorrow’s date.
select date_add(curdate(),interval 1 Day);

-- Add 2 weeks to the current date.
select date_add(curdate(),interval 2 week);

-- Subtract 3 months from today’s date.
select date_sub(curdate(),interval 3 month);

-- MEDIUM LEVEL (11–20)

-- Display all students who joined in the last 30 days.
select * from employees
where joining_date >= current_date - interval 30 Day;

-- Display students whose date of birth is more than 18 years ago.

-- Display orders placed in the current month.

-- Display orders placed in the previous month.

-- Display records created in the last 7 days.

-- Display students whose subscription expires in the next 15 days.

-- Display employees who joined exactly 1 year ago.

-- Display users who logged in during the last 24 hours.

-- Display records where the date is between today and 10 days from today.

-- Display students whose age is between 20 and 25 years.


-- HARD LEVEL (21–30)

-- Display students whose age is greater than the average age of all students.
select employee_name from employees
where age > (select avg(age) from employees);

select * from employees;

-- Display records where the difference between two dates is more than 100 days.

-- Display students grouped by year of joining.

-- Display the number of students registered each month in the current year.

-- Display students whose birthday is in the current month.

-- Display records where the date falls on a weekend.

-- Display students whose subscription expired exactly 7 days ago.

-- Display users who logged in at least twice in the last 7 days.

-- Display the oldest student from each city.

-- Display cities where the average age of students is greater than 25.


-- adding 1 month and 23 days in current date.
select date_add(date_add(curdate(),interval 1 month),interval 23 day);

select date_format('2001-01-26',"%D-%b-%Y") ;
