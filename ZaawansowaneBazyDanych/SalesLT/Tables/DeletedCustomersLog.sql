CREATE TABLE [SalesLT].[DeletedCustomersLog] (
    [HistoryID]    INT           IDENTITY (1, 1) NOT NULL,
    [CustomerID]   INT           NULL,
    [FirstName]    NVARCHAR (50) NULL,
    [LastName]     NVARCHAR (50) NULL,
    [EmailAddress] NVARCHAR (50) NULL,
    [LoggedAt]     DATETIME2 (7) DEFAULT (sysdatetime()) NULL,
    PRIMARY KEY CLUSTERED ([HistoryID] ASC)
);

