-- write a query to get the output
CREATE DATABASE c_company;
USE c_company;

CREATE TABLE c_emp ( 
    ID INT, 
    name VARCHAR(10) 
);

INSERT INTO c_emp (ID, NAME)
VALUES (1,'Emp1'), (2,'Emp2'), (3,'Emp3'), (4,'Emp4'),
       (5,'Emp5'), (6,'Emp6'), (7,'Emp7'), (8,'Emp8');

SELECT * FROM c_emp;

WITH CTE AS (
    SELECT 
        ID,
        CONCAT(ID, ' ', name) AS con_name, 
        NTILE(4) OVER (ORDER BY ID ASC) AS groups1 
    FROM c_emp
)
SELECT 
    GROUP_CONCAT(con_name ORDER BY ID SEPARATOR ', ') AS result, 
    groups1
FROM CTE
GROUP BY groups1
ORDER BY groups1;