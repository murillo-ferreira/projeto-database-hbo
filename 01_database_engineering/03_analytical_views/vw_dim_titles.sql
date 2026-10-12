USE hbo_db;
GO

CREATE OR ALTER VIEW dbo.vw_dim_titles AS
SELECT
    id AS title_id,
    title,
    genres,
    type,
    release_year,
    runtime
FROM dbo.titles
GO