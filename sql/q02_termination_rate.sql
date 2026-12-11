-- Calculate termination rate among closed trials
WITH closed_trials AS (
    SELECT status
    FROM trials
    WHERE status IN (
        'TERMINATED', 'SUSPENDED',
        'WITHDRAWN', 'COMPLETED'
    )
)
SELECT
    COUNT(*) AS closed_trials,
    SUM(CASE WHEN status IN (
        'TERMINATED', 'SUSPENDED', 'WITHDRAWN'
    ) THEN 1 ELSE 0 END) AS stopped_trials,
    ROUND(
        100.0 * SUM(CASE WHEN status IN (
            'TERMINATED', 'SUSPENDED', 'WITHDRAWN'
        ) THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0), 2
    ) AS termination_rate_pct
FROM closed_trials;