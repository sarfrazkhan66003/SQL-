/* Generate a report showing the total Sales for each Category:
	-High: If the Sales higher than 50
	-Medium: If the sales is Between 20 and 50
	-Low: If the Sales is equal or lower than 20
sort the result from lowest to highest */


select 
Category,
sum(Sales) as TotalSales
from(
	select
	OrderID,
	Sales,
	case
		when Sales>50 then 'Higher'
		when Sales>20 then 'Medium'
		else 'Low'
	end Category
	from Sales.Orders
)t
group by Category
Order by TotalSales desc


--- Using Case Statement

select
	OrderID,
	Sales,
	case
		when Sales>50 then 'Higher'
		when Sales>20 then 'Medium'
		else 'Low'
end Category
from Sales.Orders


/* Find The average Score of Customers and treat null as 0 additionally provide details such
as CustomerID and LastName*/
select
CustomerID,
LastName,
Score,
case
	when Score is null then 0
	else Score
end ScoreClean,
avg(Score) over() AvgCustomer
from Sales.Customers


----

select
CustomerID,
LastName,
Score,
case
	when Score is null then 0
	else Score
end ScoreClean,

avg(case
		when Score is null then 0
		else Score
	end) over() AvgCustomerClean,

avg(Score) over() AvgCustomer
from Sales.Customers


--Count how many times each customer has made an order with Sales grater than 30
select
	CustomerID,
	sum(case
		when Sales>30 then 1
		else 0
	end) TotalOrdersHighSales,
	count(*) TotalOrders
from Sales.Orders
group by CustomerID