CREATE DATABASE temp;
use temp;


CREATE TABLE temp1 (
id INT UNIQUE 
);

insert into temp1 values(1);
insert into temp1 values(2);

select * from temp1;
