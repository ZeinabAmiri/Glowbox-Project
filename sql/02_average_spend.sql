-- Glowbox A/B experiment | 02: mean spend per assigned user
-- Users with no purchase must remain in the denominator (spend = 0).

WITH user_spend AS (
    SELECT
        g.uid AS user_id,
        g."group" AS variant,
        COALESCE(SUM(a.spent), 0) AS total_spent
    FROM "groups" AS g
    LEFT JOIN activity AS a
        ON a.uid = g.uid
    GROUP BY g.uid, g."group"
)
SELECT
    variant,
    COUNT(*) AS assigned_users,
    ROUND(SUM(total_spent), 4) AS total_revenue,
    ROUND(AVG(total_spent), 4) AS average_spend_per_assigned_user
FROM user_spend
GROUP BY variant
ORDER BY variant;
