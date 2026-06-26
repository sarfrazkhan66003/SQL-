-- CTE (Coomon Table Expression)


-- 1) Non Recursive CTE

-- Step1: Find The total Sales for Customer

select
	CustomerID,
	sum(Sales) as TotalSales
from Sales.Orders
group by CustomerID;

-- Use Of CTE

with CTE_Total_Sales as
(
select
	CustomerID,
	sum(Sales) as TotalSales
from Sales.Orders
group by CustomerID
)
-- main Query
select
c.CustomerID,
c.FirstName,
c.LastName,
cts.TotalSales
from Sales.Customers c
left join CTE_Total_Sales cts
on cts.CustomerID = c.CustomerID ;


-- Mutiple Standalone CTE

-- Step2: Find the Last Order date per customer.

with CTE_Total_Sales as
(
select
	CustomerID,
	sum(Sales) as TotalSales
from Sales.Orders
group by CustomerID
)
, CTE_Last_Order as(
select
	CustomerID,
	max(OrderDate) as Last_Order
from Sales.Orders
group by CustomerID
)
-- main Query
select
c.CustomerID,
c.FirstName,
c.LastName,
cts.TotalSales,
clo.Last_Order
from Sales.Customers c
left join CTE_Total_Sales cts
on cts.CustomerID = c.CustomerID 
left join CTE_Last_Order clo
on clo.CustomerID = c.CustomerID 

-- Nested CTE

--- Q) Step3: Rank customers based on Total Sales Per Customers
with CTE_Total_Sales as
(
select
	CustomerID,
	sum(Sales) as TotalSales
from Sales.Orders
group by CustomerID
)
, CTE_Last_Order as(
select
	CustomerID,
	max(OrderDate) as Last_Order
from Sales.Orders
group by CustomerID
)
,CTE_Customer_Rank as
(
select
CustomerID,
TotalSales,
rank() over(Order by TotalSales desc) as CustomerRank
from CTE_Total_Sales
)
-- main Query
select
c.CustomerID,
c.FirstName,
c.LastName,
cts.TotalSales,
clo.Last_Order,
ccr.CustomerRank
from Sales.Customers c
left join CTE_Total_Sales cts
on cts.CustomerID = c.CustomerID 
left join CTE_Last_Order clo
on clo.CustomerID = c.CustomerID 
left join CTE_Customer_Rank ccr
on ccr.CustomerID = c.CustomerID


--- Q) Step4: Segment Customer Based on their total Sales.
with CTE_Total_Sales as
(
select
	CustomerID,
	sum(Sales) as TotalSales
from Sales.Orders
group by CustomerID
)
, CTE_Last_Order as(
select
	CustomerID,
	max(OrderDate) as Last_Order
from Sales.Orders
group by CustomerID
)
,CTE_Customer_Rank as
(
select
CustomerID,
TotalSales,
rank() over(Order by TotalSales desc) as CustomerRank
from CTE_Total_Sales
)
,CTE_Customer_Segment as
(
select
CustomerID,
TotalSales,
Case when TotalSales > 100 then 'High'
	 when TotalSales > 80 then 'Medium'
	 else 'Low'
End CustomerSegments
from CTE_Total_Sales
)
-- main Query
select
c.CustomerID,
c.FirstName,
c.LastName,
cts.TotalSales,
clo.Last_Order,
ccr.CustomerRank,
ccs.CustomerSegments
from Sales.Customers c
left join CTE_Total_Sales cts
on cts.CustomerID = c.CustomerID 
left join CTE_Last_Order clo
on clo.CustomerID = c.CustomerID 
left join CTE_Customer_Rank ccr
on ccr.CustomerID = c.CustomerID
left join CTE_Customer_Segment ccs
on ccs.CustomerID = c.CustomerID




-- 2) Recursive Cte

--- Q) Generate a sequence of number from ! to 20
with Series as(
	-- Anchor Query
	select
	1 as Mynumber
	union all
	-- recursive query
	select
	Mynumber + 1
	from Series 
	where Mynumber < 20
)
-- Main Query
select * from Series;

-- show the employee hierarchy by displaying each employees level within the organization.
with CTE_Emp_Hierarchy as
( 
-- Anchor Query
	select
		EmployeeID,
		FirstName,
		ManagerID,
		1 as level
	from Sales.Employees
	where ManagerID is null
	union all
	-- recursive query
	select 
		e.EmployeeID,
		e.FirstName,
		e.ManagerID,
		level + 1
	from Sales.Employees as e
	inner join CTE_Emp_Hierarchy ceh
	on e.ManagerID = ceh.EmployeeID
)
-- main Query
select * from CTE_Emp_Hierarchy;