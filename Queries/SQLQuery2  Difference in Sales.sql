-- find the differnce in sales between the current and the lowest sales
select
	OrderID,
	ProductID,
	Sales,
	FIRST_VALUE(Sales) over (Partition by ProductID Order by Sales) LowestSales,
	LAST_VALUE(Sales) over (Partition by ProductID Order by Sales
	Rows between Current Row and unbounded following) HighestSales,
	Sales - FIRST_VALUE(Sales) over(Partition by ProductID Order by Sales) As SalesDifference
from Sales.Orders