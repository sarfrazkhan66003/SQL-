-- Date & Time Function

select OrderID,OrderDate,ShipDate,CreationTime from Sales.Orders

select OrderID,CreationTime,
'2024-09-29' HardCoded,
GETDATE() Today
from Sales.Orders


--Part Extraction 

select
OrderID,
CreationTime ,
datepart(Year,CreationTime) Year_dp,
datepart(Month,CreationTime) Month_dp,
datepart(Day,CreationTime) Day_dp,
datepart(Hour,CreationTime) Hour_dp,
datepart(Quarter,CreationTime) Quarter_dp,
Year(CreationTime) Year,
Month(CreationTime) Month,
Day (CreationTime) Day
from Sales.Orders

-- Date Part
select
OrderID,
CreationTime ,
datepart(Year,CreationTime) Year_dp,
datepart(Month,CreationTime) Month_dp,
datepart(Day,CreationTime) Day_dp,
datepart(Hour,CreationTime) Hour_dp,
datepart(Quarter,CreationTime) Quarter_dp
from Sales.Orders

-- Date Name

select
OrderID,
CreationTime,
datepart(Year,CreationTime) Year_dp,
datepart(Month,CreationTime) Month_dp,
datepart(Day,CreationTime) Day_dp,
datepart(Hour,CreationTime) Hour_dp,
datepart(Quarter,CreationTime) Quarter_dp,
datename(Month,CreationTime) Month_dn,
datename(weekday,CreationTime) weekday_dn,
datename(Day,CreationTime) Day_dn,
datename(Year,CreationTime) Year_dn
from Sales.Orders 

-- Date Trunc
select
OrderID,
CreationTime,
datepart(Year,CreationTime) Year_dp,
datepart(Month,CreationTime) Month_dp,
datepart(Day,CreationTime) Day_dp,
datepart(Hour,CreationTime) Hour_dp,
datepart(Quarter,CreationTime) Quarter_dp,
datename(Month,CreationTime) Month_dn,
datename(weekday,CreationTime) weekday_dn,
datename(Day,CreationTime) Day_dn,
datename(Year,CreationTime) Year_dn,
datetrunc(year,CreationTime) Year_dt,
datetrunc(Day,CreationTime) Day_dt,
datetrunc(minute,CreationTime) minute_dt
from Sales.Orders 