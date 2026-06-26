--- Data Calculation

select 
OrderID,
OrderDate,
dateadd(day, -10, OrderDate) as TendayBefore,
dateadd(month, 3, OrderDate) as ThreeMonthsLater,
dateadd(year, 2, OrderDate) as TwoYearsLater
from Sales.Orders

-- Calculate the age of employes

select
EmployeeID,
BirthDate,
datediff(year,BirthDate,getdate()) Age
from Sales.Employees

-- Find the average shipping duration in days for each month

select
month(OrderDate) as OrderDate,
avg(datediff(day, OrderDate, ShipDate)) AvgShip
from Sales.Orders
group by month(Orderdate)

-- Time Gap Analysis
-- find the number of days between each order and the  previous order

select
OrderID,
OrderDate CurrentOrderDate,
lag(OrderDate) Over(Order by OrderDate) PreviousOrderDate,
datediff(day, lag(OrderDate) over(Order by OrderDate), OrderDate)NrofDays
from Sales.Orders