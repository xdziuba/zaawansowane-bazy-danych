CREATE TABLE [dbo].[DatabaseAuditLog] (
    [HistoryID]   INT            IDENTITY (1, 1) NOT NULL,
    [PerformedBy] [sysname]      NOT NULL,
    [EventType]   NVARCHAR (100) NULL,
    [EventDate]   DATETIME2 (7)  DEFAULT (sysdatetime()) NULL,
    PRIMARY KEY CLUSTERED ([HistoryID] ASC)
);

