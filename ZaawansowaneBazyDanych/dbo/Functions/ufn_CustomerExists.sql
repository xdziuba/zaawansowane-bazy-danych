CREATE   FUNCTION dbo.ufn_CustomerExists
(
    @FirstName NVARCHAR(50),
    @LastName  NVARCHAR(50),--dbo.P2_surname,
    @Email     NVARCHAR(50)
)
RETURNS BIT
AS
BEGIN
    RETURN (
        SELECT CASE 
            WHEN EXISTS (
                SELECT 1
                FROM [233812].Customer
                WHERE FirstName = @FirstName
                  AND LastName  = @LastName
                  AND EmailAddress = @Email
            ) THEN 1 ELSE 0
        END
    );
END;