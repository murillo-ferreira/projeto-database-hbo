USE hbo_db;
GO

CREATE OR ALTER VIEW dbo.vw_fact_watch_history AS
SELECT 
    id AS watch_id,
    user_id,
    subscription_id,
    title_id,
    watched_at,
    watch_duration,
    device_type,
    completed
FROM dbo.watch_history;
GO