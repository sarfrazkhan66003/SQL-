-- Create a new database
CREATE DATABASE employee_db;
USE employee_db;

-- Create the employee table with id and salary columns
CREATE TABLE emp (
    id INT PRIMARY KEY,
    salary DECIMAL(10,2)
);

-- Insert sample employee data
INSERT INTO emp (id, salary)
VALUES 
    (1, 5000.00),
    (2, 7000.00),
    (3, 6000.00),
    (4, 9000.00),
    (5, 8000.00);

-- Query to find the second highest salary
SELECT MAX(salary) AS second_highest_salary
FROM emp
WHERE salary < (SELECT MAX(salary) FROM emp);

-- Query using CTE with DENSE_RANK to get the second highest salary
WITH RankedSalaries AS (
    SELECT salary, DENSE_RANK() OVER (ORDER BY salary DESC) AS salary_rank
    FROM emp
)
SELECT salary AS SecondHighestSalary
FROM RankedSalaries
WHERE salary_rank = 2;
