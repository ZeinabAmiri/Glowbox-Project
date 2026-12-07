-- Glowbox A/B experiment | 03: descriptive user/day/device activity export
-- One row per assigned user + event date + observed device.
-- A user may appear more than once. DO NOT use COUNT(*) as the
-- denominator of experiment conversion rates for this output.
-- Use sql/01_conversion_rate.sql for experiment-level conversion.

SELECT
    u.id AS user_id,
    u.country,
    u.gender,
    a.device AS user_device,
    g."group" AS test_group,
    MAX(CASE WHEN COALESCE(a.spent, 0) > 0 THEN 1 ELSE 0 END) AS converted,
    COALESCE(SUM(a.spent), 0) AS total_spent,
    g.join_dt,
    a.dt AS activity_date
FROM "groups" AS g
JOIN users AS u
    ON u.id = g.uid
LEFT JOIN activity AS a
    ON a.uid = u.id
GROUP BY
    u.id, u.country, u.gender, a.device,
    g."group", g.join_dt, a.dt
ORDER BY g."group", u.id, activity_date;
