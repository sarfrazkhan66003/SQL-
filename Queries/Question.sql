CREATE DATABASE company;
USE company;

CREATE TABLE employe(
id INT PRIMARY KEY,
name VARCHAR(150),
salary INT 
);

INSERT INTO employe
(id, name, salary)
VALUES
(1, "adam", 25000),
(2, "Bob", 30000),
(3, "casey", 35000),
(4, "Loby", 40000);
SELECT * FROM employe