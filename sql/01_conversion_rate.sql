-- Glowbox A/B experiment | 01: conversion rate by assigned group
-- PostgreSQL-compatible SQL.
-- Unit of analysis: assigned USER, not activity or exported join row.
-- Conversion: at least one activity event with a strictly positive spend.
-- Do not infer conversion from SUM(spent) IS NOT NULL; zero-spend
-- activity rows are not purchases.

WITH user_conversions AS (
    SELECT
        g.uid AS user_id,
        g."group" AS variant,
        MAX(CASE WHEN COALESCE(a.spent, 0) > 0 THEN 1 ELSE 0 END) AS converted
    FROM "groups" AS g
    LEFT JOIN activity AS a
        ON a.uid = g.uid
    GROUP BY g.uid, g."group"
)
SELECT
    variant,
    COUNT(*) AS assigned_users,
    SUM(converted) AS purchasing_users,
    ROUND(100.0 * AVG(converted), 4) AS conversion_rate_pct
FROM user_conversions
GROUP BY variant
ORDER BY variant;
