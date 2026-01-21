-- =============================================
-- Zadanie 5
-- =============================================
CREATE   PROCEDURE dbo.usp_UpdateCustomer
(
    @CustomerID INT,
    @FirstName  NVARCHAR(50),
    @LastName   NVARCHAR(50),--dbo.P2_surname,
    @Email      NVARCHAR(50)
)
AS
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM [233812].Customer WHERE CustomerID = @CustomerID
    )
    BEGIN
        THROW 50002, 'Rekord nie istnieje.', 1;
    END

    UPDATE [233812].Customer
    SET FirstName = @FirstName,
        LastName  = @LastName,
        EmailAddress = @Email
    WHERE CustomerID = @CustomerID;
END;