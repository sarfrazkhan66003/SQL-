use AdventureWorksDW2022
--Heap
select * 
into FactInternetSales_HP
from FactInternetSales

--RowStore
select * 
into FactInternetSales_RS
from FactInternetSales

create Clustered index idx_FactInternetSales_RS_PK
on FactInternetSales_RS (SalesOrderNumber, SalesOrderLineNumber)


--ColumnStore
select * 
into FactInternetSales_CS
from FactInternetSales

create Clustered columnstore index idx_FactInternetSales_CS_PK
on FactInternetSales_CS