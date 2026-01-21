CREATE   TRIGGER trg_Database_AuditLog
ON DATABASE
FOR ALTER_TABLE, DROP_TABLE, CREATE_TABLE
AS
BEGIN
	SET NOCOUNT ON;

	DECLARE @data XML = EVENTDATA();
	INSERT INTO dbo.DatabaseAuditLog
        (PerformedBy, EventType)
    VALUES
	(
		ORIGINAL_LOGIN(),
		@data.value('(/EVENT_INSTANCE/EventType)[1]', 'nvarchar(100)')
	)
END;