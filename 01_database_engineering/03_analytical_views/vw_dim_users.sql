USE hbo_db;
GO

CREATE OR ALTER VIEW dbo.vw_dim_users AS
SELECT
    id AS user_id,
    name,
    email,
    date_created AS registration_date
FROM dbo.users
GO