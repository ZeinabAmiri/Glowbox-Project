-- Glowbox A/B experiment | 04: descriptive group-level segments.
-- Aggregate transactions to unique users BEFORE segmenting.
-- These are exploratory comparisons, not powered causal sub-tests.

WITH per_user AS (
    SELECT
        g.uid AS user_id,
        g."group" AS variant,
        u.country,
        u.gender,
        MAX(CASE WHEN COALESCE(a.spent, 0) > 0 THEN 1 ELSE 0 END) AS converted,
        COALESCE(SUM(a.spent), 0) AS total_spent
    FROM "groups" AS g
    JOIN users AS u
        ON u.id = g.uid
    LEFT JOIN activity AS a
        ON a.uid = g.uid
    GROUP BY g.uid, g."group", u.country, u.gender
)
SELECT
    variant,
    country,
    gender,
    COUNT(*) AS assigned_users,
    SUM(converted) AS purchasing_users,
    ROUND(100.0 * AVG(converted), 2) AS conversion_rate_pct,
    ROUND(AVG(total_spent), 4) AS average_spend_per_user
FROM per_user
GROUP BY variant, country, gender
ORDER BY variant, country, gender;
