select
FirstName,
LastName
from Sales.Customers

Union

select 
FirstName,
LastName
from Sales.Employees

-- Order of columns

select
CustomerID,
LastName
from Sales.Customers

Union

select 
EmployeeID,
LastName
from Sales.Employees

-- Aliases

select
CustomerID as ID,
LastName as Last_Name
from Sales.Customers

Union

select 
EmployeeID,
LastName
from Sales.Employees


--- Union All
select
FirstName,
LastName
from Sales.Customers

Union all

select 
FirstName,
LastName
from Sales.Employees

--- Except

select
FirstName,
LastName
from Sales.Customers

except

select 
FirstName,
LastName
from Sales.Employees

--- Intersect

select
FirstName,
LastName
from Sales.Customers

intersect

select 
FirstName,
LastName
from Sales.Employees

--- Order are stored in separate table (Order and OrderArchive) Combine all orders into one report without dublicates
select * from Sales.Orders
union
select * from Sales.OrdersArchive


select
       'Orders' as SourceTable
      ,[OrderID]
      ,[ProductID]
      ,[CustomerID]
      ,[SalesPersonID]
      ,[OrderDate]
      ,[ShipDate]
      ,[OrderStatus]
      ,[ShipAddress]
      ,[BillAddress]
      ,[Quantity]
      ,[Sales]
      ,[CreationTime]
from Sales.Orders

union

select 
       'OrdersArchive' as SourceTable
      ,[OrderID]
      ,[ProductID]
      ,[CustomerID]
      ,[SalesPersonID]
      ,[OrderDate]
      ,[ShipDate]
      ,[OrderStatus]
      ,[ShipAddress]
      ,[BillAddress]
      ,[Quantity]
      ,[Sales]
      ,[CreationTime]
from Sales.OrdersArchive
Order by OrderID