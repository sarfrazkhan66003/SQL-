select OrderID,OrderDate,
sum(Sales) over() TotalSales
from Sales.Orders