CREATE DATABASE sql_practice;
USE sql_practice;

CREATE TABLE students (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50),
    marks INT,
    age INT
);
INSERT INTO students (id, name, city, marks, age) VALUES
(1, 'Sarfaraj', 'Bhopal', 85, 22),
(2, 'Aman', 'Indore', 72, 21),
(3, 'Ravi', 'Bhopal', 65, 20),
(4, 'Ankit', 'Gwalior', 55, 19),
(5, 'Sanjay', 'Indore', 90, 23),
(6, 'Farhan', 'Bhopal', 78, 22),
(7, 'Karan', 'Jabalpur', 48, 18),
(8, 'Arjun', 'Indore', 82, 21),
(9, 'Neha', 'Bhopal', 60, 20),
(10, 'Suresh', 'Ujjain', 35, 19),
(11, 'Pankaj', 'Bhopal', 88, 22),
(12, 'Ajay', 'Indore', 40, 18),
(13, 'Nitin', 'Gwalior', 70, 21),
(14, 'Rohan', 'Bhopal', 58, 20),
(15, 'Faizan', 'Indore', 92, 23);

INSERT INTO students (id, name, city, marks, age)
VALUES (16, 'Rabbani', 'Bhopal', 75, 22);

-- Display all records from the students table.
select * from students;

-- Display only name and city columns.
select name,city from students;

-- Show students who belong to Bhopal.
select * from students
where city = "bhopal";

-- Display students whose marks are greater than 60.
select * from students
where marks > 60;

-- Display students whose age is less than 20.
select * from students
where age <20;

-- Show students whose city is Indore or Bhopal.
select * from students
where city = "bhopal" or city= "indore";

-- Display students whose name starts with A.
select * from students
where name like "A%";


-- Show students whose city is Indore or Bhopal.
select * from students
where city = "bhopal" or city= "indore";

-- Sort students by marks in ascending order.
select * from students 
order by marks asc;

-- Display the first 5 students.
select * from students 
order by id
limit 5;

-- Display students whose marks are between 50 and 70.
select * from students
where marks between 50 and 70;

-- MEDIUM -- 

-- Display students whose name ends with n.
select * from students
where name like "%N";

-- Display students whose name has exactly 5 characters.
SELECT *
FROM students
WHERE name LIKE "_____";

-- Display students whose marks are not between 40 and 60.
select * from students 
where marks not between 40 and 60;

-- Display students who are not from Bhopal.
select * from students 
where city != "bhopal";

-- Display students whose city is Bhopal or Indore using IN.
select * from students 
where city in ("Bhopal" or "indore");

-- Sort students by marks in descending order.
select * from students 
order by marks desc;

-- Display 3rd to 7th students using LIMIT and OFFSET.
select * from students
order by id 
limit
2,5;

-- Display students whose name has 'ar' in it.
select * from students
where name like "%ar%";

-- Display students older than 18, sorted by age.
select * from students 
where age > 18
order by age;

-- Display only top 5 students based on highest marks.
select * from students 
order by marks desc
limit 5;

-- HARD --

-- Display students whose second letter in name is a.
SELECT * FROM students
where name like "_a%";

-- Display students whose name length is more than 6 characters.
select * from students 
where length(name)>6;

-- Display students whose marks are either below 40 or above 80.
select * from students
where marks<40 or marks>80;

-- Display students whose name starts with S and ends with j.
select * from students
where name like "S%j";

-- Display students whose city is not in Bhopal or Indore.
select * from students
where city not in ("Bhopal","Indore");

-- Display top 3 students, skipping the first 2 highest marks.
select * from students 
order by marks desc
limit 2,3;

-- Display students whose 3rd to 5th characters in name are far.
select * from students 
where name like "__far%";

-- Display students whose name starts with a vowel.
select * from students
WHERE name LIKE 'A%' 
   OR name LIKE 'E%' 
   OR name LIKE 'I%' 
   OR name LIKE 'O%' 
   OR name LIKE 'U%';


--  students whose marks are between average difficulty range (60–85).
SELECT *
FROM students
WHERE marks BETWEEN 60 AND 85;


-- Display students in random order but show only 5 records.
SELECT *
FROM students
ORDER BY RAND()
LIMIT 5;

-- PHASE 2 --

-- Count total number of students.
select count(id) as total_num_Stud from students ;


-- Find the maximum marks scored by any student.
select max(marks) as maxi_marks from students;

-- Find the minimum age of students.
select min(age) as min_age from students;

-- Find the average marks of all students.
select avg(marks) as avg_marks from students;

-- Find the sum of marks of all students.
select sum(marks) as sum_marks from students;

-- Count how many students are from Bhopal.
select count(id) from students
where city = 'Bhopal';

-- Display city-wise student count.
select count(id) , city from students
group by city;

-- Display average marks of students from each city.
select avg(marks), city from students
group by city;

-- Find the highest marks in Indore.
select max(marks) from students
where city = 'Indore';

-- Find the total marks scored by students from Bhopal.
select sum(marks) from students
where city='Bhopal';

-- MEDIUM --

-- Display city-wise average marks where average marks are greater than 70.
select avg(marks), city from students
group by city
having avg(marks)> 70;

-- Display city-wise student count where more than 3 students belong to the city.
select count(id), city from students
group by city
having count(id) > 3;

-- Display city-wise maximum marks sorted in descending order.
select max(marks),city from students
group by city
order by max(marks) desc;

-- Display average age per city.
select avg(age),city from students
group by city;

-- Display total marks per city where city is not Bhopal.
select sum(marks), city from students
-- where city !="bhopal"
group by city
having city != 'Bhopal';

-- Display number of students per age.
select count(id),age from students
group by age;

-- Find cities where the minimum marks are below 50.
select min(marks), city from students
group by city
having min(marks) < 50;

-- Display city-wise average marks, sorted by average marks.
select avg(marks),city from students
group by city
order by avg(marks);

-- Display count of students who scored more than 60 marks, grouped by city.
select city,count(*) from students
where marks > 60
group by city;

-- Display age-wise student count where count is greater than 1
select count(age),age from students
group by age
having count(age)>1;

-- HARD --
-- Display cities where average marks are between 60 and 85.
SELECT avg(marks),city from students
group by city
having avg(marks) between 60 and 85;
-- Display cities where total marks are greater than 300.
select sum(marks),city from students
group by city
having sum(marks) > 300;

-- Display cities where maximum marks are greater than 85.
select max(marks) ,city from students
group by city
having max(marks) > 85;

-- Display cities having more than 2 students and average marks above 70.
select count(*),avg(marks),city from students
group by city
having count(*) > 2
and avg(marks) > 70;

-- Display age groups where average marks are greater than overall average marks.
select avg(marks) as avg_marks, age from students
group by age 
having avg(marks) > 
(select avg(marks) from students);

-- Display cities where the difference between max and min marks is greater than 30.
select min(marks), max(marks), (MAX(marks) - MIN(marks)) AS marks_difference , city from students
group by city
having (MAX(marks) - MIN(marks))>30;

-- Display cities where student count is equal to the maximum student count among all cities.
SELECT city, COUNT(*) AS student_count
FROM students
GROUP BY city
HAVING COUNT(*) = (
    SELECT MAX(city_count)
    FROM (
        SELECT COUNT(*) AS city_count
        FROM students
        GROUP BY city
    ) AS temp
);


-- Display cities having at least one student scoring below 40.
select city from students
group by city
having min(marks)<40;

-- Display cities where average age is greater than 21.
select avg(age),city from students
group by city
having avg(age)>21;

-- Display cities where both minimum marks are above 50 and average marks are above 70.
SELECT city,
       MIN(marks) AS min_marks,
       AVG(marks) AS avg_marks
FROM students
GROUP BY city
HAVING MIN(marks) > 50
   AND AVG(marks) > 70;
