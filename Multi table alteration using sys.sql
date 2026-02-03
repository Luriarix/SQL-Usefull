DECLARE @SQL nvarchar(max);

DECLARE cur CURSOR LOCAL FAST_FORWARD FOR
	select 'SELECT TOP 0 * FROM ' + QUOTENAME(s.name) + '.' + QUOTENAME(t.name) + ';'
	from sys.tables t
	left join sys.schemas s on t.schema_id = s.schema_id
	where s.name = 'dbo'

BEGIN
	OPEN cur;

	FETCH NEXT FROM cur INTO @SQL;
	WHILE @@FETCH_STATUS = 0
	BEGIN
		EXEC sys.sp_executesql @SQL;
		FETCH NEXT FROM cur INTO @SQL;
	END;

	CLOSE cur;
	DEALLOCATE cur;
END;

/*
-- alternative

DECLARE @SQL nvarchar(max);

SELECT @SQL = STRING_AGG(
    'SELECT TOP 0 * FROM ' 
    + QUOTENAME(s.name) + '.' + QUOTENAME(t.name) + ';',
    CHAR(13) + CHAR(10)
)
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
WHERE s.name = 'dbo';

EXEC sys.sp_executesql @SQL;

*/