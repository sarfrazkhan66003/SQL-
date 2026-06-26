create database table_payment;
use table_payment;

create table payment(
id int primary key,
customer varchar(150),
mode varchar(150),
city varchar(150)
);

insert into payment
(id, customer, mode, city)
values
(101, "olivia Barett", "Net Banking", "Port Land"),
(102, "Ethan Sinclair", "Credit card", "Miami"),
(103, "Maya Hernander", "Credit card", "Seattle"),
(104, "Liam Donovan", "Net Banking", "Denver"),
(105, "Sophia Nguyen", "Credit card", "New Orleans"),
(106, "Caleb Faster", "Debit card", "Minneapolis"),
(107, "Ava Patel", "Debit card", "Phoenix"),
(108, "Lucas Carter", "Net Banking", "Boston"),
(109, "Isabella Martinez", "Net Banking", "Nash Ville"),
(110, "Jackson Brook", "Credit card", "Boston");

select mode, count(customer)
from payment
group by mode;