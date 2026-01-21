CREATE TABLE [SalesLT].[ProductInventory] (
    [ProductID]    INT      NOT NULL,
    [Quantity]     INT      NOT NULL,
    [ModifiedDate] DATETIME CONSTRAINT [DF_ProductInventory_ModifiedDate] DEFAULT (getdate()) NOT NULL,
    CONSTRAINT [PK_ProductInventory] PRIMARY KEY CLUSTERED ([ProductID] ASC),
    CONSTRAINT [CK_ProductInventory_Quantity] CHECK ([Quantity]>=(0)),
    CONSTRAINT [FK_ProductInventory_Product] FOREIGN KEY ([ProductID]) REFERENCES [SalesLT].[Product] ([ProductID]) ON DELETE CASCADE
);

