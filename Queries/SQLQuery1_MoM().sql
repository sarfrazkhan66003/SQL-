--- Analyze the month-over-month performance by finding the percentage change in slaes between 
-- the current and previous months

select
*,
CurrentMonthSales - PreviousMonthSales as MoM_Change,
round(cast((CurrentMonthSales - PreviousMonthSales) as float)/PreviousMonthSales *100,1) as MoM_Perc
from(
select
	  Month(OrderDate) OrderMonth,
	  sum(Sales) CurrentMonthSales,
	  lag(sum(Sales)) over(Order by Month(OrderDate)) PreviousMonthSales
from Sales.Orders
group by
	    Month(OrderDate)
)t
