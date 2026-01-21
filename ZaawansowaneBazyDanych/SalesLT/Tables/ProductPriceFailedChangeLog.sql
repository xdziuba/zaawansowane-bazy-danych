CREATE TABLE [SalesLT].[ProductPriceFailedChangeLog] (
    [ID]          INT             IDENTITY (1, 1) NOT NULL,
    [ProductID]   INT             NULL,
    [OldPrice]    DECIMAL (12, 2) NULL,
    [NewPrice]    DECIMAL (12, 2) NULL,
    [AttemptedAt] DATETIME2 (7)   DEFAULT (sysdatetime()) NULL,
    [InfoMsg]     NVARCHAR (200)  NULL,
    PRIMARY KEY CLUSTERED ([ID] ASC)
);

