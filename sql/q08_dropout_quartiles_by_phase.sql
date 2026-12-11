-- Divide eligible trials into dropout quartiles by phase
WITH dropout_quartiles AS (
    SELECT
        t.phase_std,
        p.nct_id,
        p.dropout_rate,
        NTILE(4) OVER (
            PARTITION BY t.phase_std
            ORDER BY p.dropout_rate, p.nct_id
        ) AS quartile
    FROM participant_flow p
    JOIN trials t ON p.nct_id = t.nct_id
    WHERE p.dropout_eligible_flag = 1
      AND p.dropout_rate BETWEEN 0 AND 1
)
SELECT
    phase_std,
    quartile,
    COUNT(*) AS trial_count,
    ROUND(MIN(dropout_rate) * 100, 2) AS min_dropout_pct,
    ROUND(AVG(dropout_rate) * 100, 2) AS avg_dropout_pct,
    ROUND(MAX(dropout_rate) * 100, 2) AS max_dropout_pct
FROM dropout_quartiles
GROUP BY phase_std, quartile
ORDER BY phase_std, quartile;