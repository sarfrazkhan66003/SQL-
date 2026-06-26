--- Null Function

--- Find The Average Score of the customers?

select
CustomerID,
Score,
coalesce(Score,0) Score2,
avg(score) over()AvgScores,
avg(coalesce(Score,0))  over() AvgScore2
from Sales.Customers

/* Display the full name of customers in a single field by merging their first and last name
and add 10 bonous points to each customer's score.*/

select
CustomerID,
FirstName,
LastName,
FirstName + ' ' + coalesce(LastName,'') as FullName,
Score,
coalesce(Score,0) + 10 as ScoreWithBonous
from Sales.Customers