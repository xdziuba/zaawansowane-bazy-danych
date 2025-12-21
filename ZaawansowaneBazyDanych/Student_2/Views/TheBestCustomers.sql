CREATE VIEW Student_2.TheBestCustomers
AS
SELECT
c.CustomerID,
c.CompanyName,
SUM(oh.TotalDue) AS MoneySpent

FROM [233812].Customer c
JOIN SalesLT.SalesOrderHeader oh ON c.CustomerID = oh.CustomerID
GROUP BY c.CustomerID, c.CompanyName
HAVING SUM (oh.TotalDue) > 50000;