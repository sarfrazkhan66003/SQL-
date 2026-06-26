--- find the running total of sales for each month


with CTE_Monthly_Summary as(
	select
	DATETRUNC(month,OrderDate) OrderMonth,
	sum(Sales) TotalSales,
	count(Quantity) TotalQuantities
	from Sales.Orders
	group by DATETRUNC(month,OrderDate)
)
select
OrderMonth,
TotalSales,
sum(TotalSales) over(Order by OrderMonth) as RunningTotal
from CTE_Monthly_Summary;


-- Provide view that combines datails from orders,products,customers,and employees.
Create VIEW Sales.V_Order_Details as(
	select
	o.OrderID,
	o.OrderDate,
	p.Product,
	p.Category,
	coalesce(c.FirstName,'')+' '+coalesce(c.LastName,'') CustomerName,
	c.Country CustomerCountry,
	coalesce(e.FirstName,'')+' '+coalesce(e.LastName,'') SalesName,
	e.Department,
	o.Sales,
	o.Quantity
	from Sales.Orders o
	left join Sales.Products p
	on p.ProductID = o.ProductID
	left join Sales.Customers c
	on c.CustomerID = o.CustomerID
	left join Sales.Employees e
	on e.EmployeeID = o.SalesPersonID
	)

select * from Sales.V_Order_Details;


--- Provides a view for EU Sales team that combines details from all tables and excludes data related to the usa.
create view Sales.V_Order_Details_EU as(
	select
	o.OrderID,
	o.OrderDate,
	p.Product,
	p.Category,
	coalesce(c.FirstName,'')+' '+coalesce(c.LastName,'') CustomerName,
	c.Country CustomerCountry,
	coalesce(e.FirstName,'')+' '+coalesce(e.LastName,'') SalesName,
	e.Department,
	o.Sales,
	o.Quantity
	from Sales.Orders o
	left join Sales.Products p
	on p.ProductID = o.ProductID
	left join Sales.Customers c
	on c.CustomerID = o.CustomerID
	left join Sales.Employees e
	on e.EmployeeID = o.SalesPersonID
	where c.Country != 'USA')

select * from Sales.V_Order_Details_EU