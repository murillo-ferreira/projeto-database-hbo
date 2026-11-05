USE hbo_db;
GO

DROP TABLE IF EXISTS dbo.dates;
GO

CREATE TABLE dates
(
    myDate date,
    myYear int,
    myMonth tinyint,
    myDay tinyint,
    weekdayNumber tinyint,
    weekdayName varchar(10)
);
GO

INSERT INTO dates(myDate)
SELECT TOP(2557)
    DATEADD(DAY, ROW_NUMBER() OVER(ORDER BY (SELECT NULL)), '2019-12-31')
FROM sys.objects A
CROSS JOIN sys.objects B
GO

UPDATE dates
SET myYear        = YEAR(myDate),
    myMonth       = MONTH(myDate),
    myDay         = DAY(myDate),
    weekdayNumber = DATEPART(WEEKDAY, myDate),
    weekdayName   = DATENAME(WEEKDAY, myDate);
GO