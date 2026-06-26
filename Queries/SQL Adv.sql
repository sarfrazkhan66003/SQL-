select * from Sales.Orders;

select 
OrderID,
OrderDate,
ProductID,
Sales,
sum(Sales) over() TotalSales,
sum(Sales) over(partition by ProductID) TotalSalesByProducts
from Sales.Orders;

--- Rank()
select 
OrderID,
OrderDate,
ProductID,
Sales,
rank() over (order by Sales desc) RankSales
from Sales.Orders;

-- Aggregate Functons:--

-- count() ---
select * from Sales.Orders;

select count(*) TotalOrders
from Sales.Orders;

select
	OrderID,
	OrderDate,
	count(*) over() TotalOrders
from Sales.Orders;

select
	OrderID,
	OrderDate,
	CustomerID,
	count(*) over() TotalOrders,
	count(*) over(partition by CustomerID) OrderByCustomers
from Sales.Orders;

select *,
count(*) over() TotalCustomers
from Sales.Customers;

select *,
count(*) over() TotalCustomers,
count(*) over() TotalScores
from Sales.Customers;

select 
	OrderID,
	count(*) over(partition by OrderID) CheckPK
from Sales.Orders;

select * from Sales.OrdersArchive;

select 
	OrderID,
	count(*) over(partition by OrderID) CheckPK
from Sales.OrdersArchive;

select *
from(select 
		OrderID,
		count(*) over(partition by OrderID) CheckPK
	from Sales.OrdersArchive
)t where CheckPK>1;



-- Sum() --

select
	OrderID,
	OrderDate,
	Sales,
	sum(Sales) over() TotalSales
from Sales.Orders;

select
	OrderID,
	OrderDate,
	Sales,
	sum(Sales) over() TotalSales,
	sum(Sales) over(partition by ProductID) SalesbyProducts
from Sales.Orders;

select
OrderID,
ProductID,
Sales,
sum(Sales) over() TotalSales
from Sales.Orders;


select
OrderID,
ProductID,
Sales,
sum(Sales) over() TotalSales,
Sales/ sum(Sales) over() * 100
from Sales.Orders;

select
OrderID,
ProductID,
Sales,
sum(Sales) over() TotalSales,
cast(Sales as float) / sum(Sales) over() * 100 PercentageofTotal
from Sales.Orders;
