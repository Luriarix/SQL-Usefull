DECLARE
    @temp Varchar(10);

DECLARE cur CURSOR LOCAL FAST_FORWARD FOR
    SELECT [name]
    FROM dbo.temp;

OPEN cur;

FETCH NEXT FROM cur INTO @temp;
WHILE @@FETCH_STATUS = 0
BEGIN
    EXEC SP
        @temp = @temp;

    FETCH NEXT FROM cur INTO @temp;
END;

CLOSE cur;
DEALLOCATE cur;
