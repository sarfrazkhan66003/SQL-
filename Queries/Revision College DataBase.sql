-- Create a table Library(BookID,Title,Author,Price,Copies)
create database college;
use college;

create table library(
bookid int primary key,
title varchar(50),
author_name varchar(50),
price int,
copies int
);

insert into library
(bookid,title,author_name,price,copies)
values
(1,"Python","Sharma",50,2),
(2,"C++","Pandey",60,3),
(3,"Java","Rabani",40,4);

select * from lib;

UPDATE library
SET price = 65
WHERE bookid = 1;

Delete from library
where copies < 1;
set sql_safe_updates = 0;

update lib
set price =100
where title = "c++";

ALTER TABLE library
ADD COLUMN `C` VARCHAR(50);

ALTER TABLE library
DROP COLUMN `C`;

ALTER TABLE library
RENAME TO lib;

