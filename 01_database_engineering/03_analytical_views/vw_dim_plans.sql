USE hbo_db;
GO

CREATE OR ALTER VIEW dbo.vw_dim_plans
AS
SELECT 
    id AS plan_id,
    name,
    price,
    description
FROM dbo.plans;
GO