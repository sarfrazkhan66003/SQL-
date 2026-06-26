-- list all the matches btw teams, if matches are played once
create database cricket;
use cricket;

CREATE TABLE team ( 
name varchar(20) 
);
INSERT INTO team (name) VALUES ('India'), ('Pak'), ('Aus'), ('Eng');

drop table team;

select * from team;

-- Use a CTE with ROW_NUMBER() to assign a unique row number to each team
WITH CTE AS (
    SELECT name, ROW_NUMBER() OVER (ORDER BY name ASC) AS rn
    FROM team
)
-- Select each unique pair of teams (each match once)
SELECT a.name AS TeamA, b.name AS TeamB
FROM CTE AS a
JOIN CTE AS b ON a.rn < b.rn;