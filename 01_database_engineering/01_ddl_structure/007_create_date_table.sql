USE hbo_db;
GO

DROP TABLE IF EXISTS dbo.dates;
GO

CREATE TABLE dates
(
    [date] DATE PRIMARY KEY NOT NULL,
    year INT,
    month TINYINT,
    day TINYINT,
    weekdayNumber TINYINT,
    weekdayName VARCHAR(10),
    monthName VARCHAR(10),
    yearMonth VARCHAR(10),
    yearMonthKey INT
);
GO

INSERT INTO dates([date])
SELECT TOP(2557)
    DATEADD(DAY, ROW_NUMBER() OVER(ORDER BY (SELECT NULL)), '2019-12-31')
FROM sys.objects A
CROSS JOIN sys.objects B
GO

UPDATE dates
SET year        = YEAR([date]),
    month       = MONTH([date]),
    day         = DAY([date]),
    weekdayNumber = DATEPART(WEEKDAY, [date]),
    weekdayName   = DATENAME(WEEKDAY, [date]),
    monthName     = DATENAME(MONTH, [date]),
    yearMonth     = CONCAT(CAST(YEAR([date]) AS VARCHAR),  ' ', LEFT(DATENAME(MONTH, [date]), 3)),
    yearMonthKey  = (YEAR([date]) * 100) + DATEPART(MONTH, [date]);
GO

BEGIN TRAN;
    ALTER TABLE dates
        ALTER COLUMN year INT NOT NULL;
    ALTER TABLE dates
        ALTER COLUMN month TINYINT NOT NULL;
    ALTER TABLE dates
        ALTER COLUMN day TINYINT NOT NULL;
    ALTER TABLE dates
        ALTER COLUMN weekdayNumber TINYINT NOT NULL;
    ALTER TABLE dates
        ALTER COLUMN weekdayName VARCHAR(10) NOT NULL;
    ALTER TABLE dates
        ALTER COLUMN monthName VARCHAR(10) NOT NULL;
    ALTER TABLE dates
        ALTER COLUMN yearMonth VARCHAR(10) NOT NULL;
    ALTER TABLE dates
        ALTER COLUMN yearMonthKey INT NOT NULL;
COMMIT TRAN;
GO