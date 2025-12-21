CREATE FUNCTION Student_2.ufn_IsPriceHigherThanCurrent
(
    @ProductJson NVARCHAR(MAX)
)
RETURNS BIT
AS
BEGIN
	DECLARE @ProductID INT;
	DECLARE @JsonPrice DECIMAL(18,2);
	DECLARE @CurrentPrice DECIMAL(18,2);

	SELECT
    @ProductID = ProductID,
    @JsonPrice = NewPrice

    FROM OPENJSON(@ProductJson)
    WITH (
        ProductID INT '$.ProductID',
        NewPrice DECIMAL(18,2) '$.NewPrice'
    );


	SELECT @CurrentPrice = ListPrice
	FROM SalesLT.Product
    WHERE ProductID = @ProductID;

	IF @JsonPrice > @CurrentPrice
        RETURN 1;

	RETURN 0;
END;