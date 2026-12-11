-- Summarize reasons for trials stopping early
WITH reasons AS (
    SELECT
        COALESCE(reason_category, 'Missing reason')
            AS reason_category,
        COUNT(*) AS trial_count
    FROM termination_reasons
    GROUP BY COALESCE(reason_category, 'Missing reason')
)
SELECT
    reason_category,
    trial_count,
    ROUND(
        100.0 * trial_count / SUM(trial_count) OVER (),
        2
    ) AS percentage
FROM reasons
ORDER BY trial_count DESC;