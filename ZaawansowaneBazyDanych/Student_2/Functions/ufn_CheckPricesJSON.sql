CREATE FUNCTION Student_2.ufn_CheckPricesJSON()
RETURNS TABLE
AS
RETURN
(
	SELECT
    p.ProductID,
    p.Name,
    Student_2.ufn_IsPriceHigherThanCurrent(
            CONCAT('{"ProductID":', p.ProductID, ',"NewPrice":', p.ListPrice + 10, '}')
        ) AS IsHigher
    FROM SalesLT.Product p
);