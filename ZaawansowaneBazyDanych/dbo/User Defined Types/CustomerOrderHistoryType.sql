CREATE TYPE [dbo].[CustomerOrderHistoryType] AS TABLE (
    [Product]    NVARCHAR (100) NULL,
    [OrderDate]  DATETIME       NULL,
    [Quantity]   INT            NULL,
    [TotalPrice] MONEY          NULL);

