-- find the lowest and highest sales for each product

select
	OrderID,
	ProductID,
	Sales,
	FIRST_VALUE(Sales) over (Partition by ProductID Order by Sales) LowestSales,
	LAST_VALUE(Sales) over (Partition by ProductID Order by Sales
	Rows between Current Row and unbounded following) HighestSales,
	FIRST_VALUE(Sales) over(Partition by ProductID Order by Sales Desc) HighestSales2,
	min(Sales) over (Partition by ProductID) LowestSales2,
	max(Sales) over (Partition by ProductID) HighestSales3
from Sales.Orders