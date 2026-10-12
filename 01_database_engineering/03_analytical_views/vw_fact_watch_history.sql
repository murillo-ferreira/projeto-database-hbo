USE hbo_db;
GO

CREATE OR ALTER VIEW dbo.vw_fact_watch_history AS
SELECT 
    id AS watch_id,
    user_id,
    title_id,
    watched_at,
    watch_duration,
    completed
FROM dbo.watch_history;
GO