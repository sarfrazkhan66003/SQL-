-- Rank Customers based on their total amount of sales

-- main query
select
*,
rank() over(Order by TotalSales Desc) CustomerRank
from
	-- Subquery
	(select CustomerID,
	sum(Sales) TotalSales
	from Sales.Orders
	group by CustomerID)t


-- Find the product that have a price higher than the average price of all product

--Main Query
select 
*
from
	-- Subquery
	(select
	ProductID,
	Price,
	avg(Price) over() AvgPrice
	from Sales.Products)t
	where price > AvgPrice


-- Show the productIDs,Product Names,Prices,and the total number of orders.

--- Main Query
select
	ProductID,
	Product,
	Price,
	-- SubQuery
	(select count(*) from Sales.Orders) as ToatalOrders
from Sales.Products


-- Join Clause

-- Show all Customers Details And Find the total Orders of each Customers.

select 
c.*,
o.TotalOrders
from Sales.Customers c
left join(
	select 
	CustomerID,
	count(*) TotalOrders
	from Sales.Orders
	group by CustomerID) o
on c.CustomerID = o.CustomerID 

-- Where Clause


-- Find the products that have a price higher than the average price of all Products

select
ProductID,
Price,
(Select avg(Price) from Sales.Products) AvgPrice
from Sales.Products
Where Price > (Select avg(Price) from Sales.Products)

-- Logical Operators
-- In operators

--- Sowthe details of Orders made by Customers in Germany.
select 
*
from Sales.Orders
where CustomerID in 
(select CustomerID from Sales.Customers
where Country = 'Germany')


--- Sowthe details of Orders made by Customerswho are not in Germany.
select 
*
from Sales.Orders
where CustomerID in 
(select CustomerID from Sales.Customers
where Country != 'Germany')

-- Any Operator
-- Q) Find femal employees whose Salaries are greater than the Salaries of any male employees.

select
	EmployeeID,
	FirstName,
	Salary
from Sales.Employees
where Gender = 'F'
and Salary > any (select Salary from Sales.Employees where Gender = 'M');



--show all Customer details and find the total orders of each customers

select *,
(select count(*) from Sales.Orders o where o.CustomerID = c.CustomerID) TotalSales
from Sales.Customers c

-- Exists

-- Q) Show the details of orders made by customers in germany 

select *
from Sales.Orders o
where exists(select 1 
				from Sales.Customers c
				where Country = 'Germany'
				and o.CustomerID = c.CustomerID)


select *
from Sales.Orders o
where not exists(select 1 
				from Sales.Customers c
				where Country = 'Germany'
				and o.CustomerID = c.CustomerID)