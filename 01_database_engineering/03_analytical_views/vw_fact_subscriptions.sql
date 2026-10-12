USE hbo_db;
GO

CREATE OR ALTER VIEW dbo.vw_fact_subscriptions AS
SELECT  
        id AS subscriptions_id,
        user_id,
        plan_id,
        status,
        begin_date,
        end_date,
        DATEDIFF(month, begin_date, ISNULL(end_date, GETDATE())) AS total_months_spent
FROM dbo.subscriptions
GO