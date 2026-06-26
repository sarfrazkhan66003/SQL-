create database social_media;
use social_media;

create table time_of_user(
age int,
gender varchar(50),
spent_hour int,
platform varchar(50),
interest varchar(50),
location varchar(150),
demographic varchar(150),
profession varchar(150)
);

load data infile "C:\Program Files\MySQL\MySQL Server 8.0"
into table time_of_user
fields terminated by ","
enclosed by "''"
lines terminated by '\n'
ignore 1  rows;