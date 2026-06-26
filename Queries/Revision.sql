select * from customers as c
left join orders as o
on c.customer_id = o.customer_id;

select * from orders;

select * from customers as c
inner join orders as o
on c.customer_id = o.customer_id;

select * from customers as c
right join orders as o
on c.customer_id = o.customer_id;


select * from customers as c
left join orders as o
on c.customer_id = o.customer_id

union

select * from customers as c
right join orders as o
on c.customer_id = o.customer_id;