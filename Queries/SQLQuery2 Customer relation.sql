--In order to analyze customer loyalty, rank customers based on the average days between theirs
-- orders

select 
CustomerID,
avg(DaysUntilNextOrder) AvgDays,
rank() over (Order by coalesce(avg(DaysUntilNextOrder), 999999)) RankAvg
from(
	select 
	OrderID,
	CustomerID,
	OrderDate CurrentOrder,
	lead(OrderDate) over (Partition by CustomerID Order by OrderDate) NextOrder,
	DATEDIFF(day,OrderDate,lead(OrderDate) Over (Partition by CustomerID Order by OrderDate)) DaysUntilNextOrder
	from Sales.Orders
)t
group by 
		CustomerID