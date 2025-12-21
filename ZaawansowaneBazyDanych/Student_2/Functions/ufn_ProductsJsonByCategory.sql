CREATE FUNCTION Student_2.ufn_ProductsJsonByCategory
(
    @CategoryName NVARCHAR(50)
)
RETURNS NVARCHAR(MAX)
AS
BEGIN
RETURN (
	SELECT
	p.ProductID,
	p.Name,
	p.ProductNumber,
	p.ListPrice,
	p.Color,
	pc.Name AS Category

    FROM SalesLT.Product p
	JOIN SalesLT.ProductCategory pc ON p.ProductCategoryID = pc.ProductCategoryID

    WHERE pc.Name = @CategoryName
    FOR JSON PATH
);
END;