SET NOCOUNT ON;

DECLARE @block bigint = 1000000000000;
DECLARE @remainder bigint = 0;
DECLARE @completed bigint = 0;
DECLARE @i int = 1;
DECLARE @start datetime2(7) = SYSUTCDATETIME();

WHILE @i <= 100000000
BEGIN
    SET @remainder = @remainder + @i;
    IF @remainder >= @block
    BEGIN
        SET @remainder = @remainder - @block;
        SET @completed = @completed + @block;
    END;
    SET @i = @i + 1;
END;

DECLARE @finish datetime2(7) = SYSUTCDATETIME();
SELECT '==========================';
SELECT 'sql - mssql';
SELECT @completed + @remainder;
SELECT DATEDIFF_BIG(MICROSECOND, @start, @finish) / 1000000.0;
