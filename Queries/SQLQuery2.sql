-- Find the total sales across all orders
select ProductID,OrderDate,OrderID, Sum(Sales) TotalSlaes 
from Sales.Orders group by ProductID,OrderDate,OrderID;

select ProductID,OrderDate,OrderID, Sum(Sales) over(Partition by ProductID) TotalSlaesByProducts
from Sales.Orders;