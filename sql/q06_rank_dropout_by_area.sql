-- Rank therapeutic areas by average participant dropout
WITH trial_area AS (
    SELECT DISTINCT nct_id, therapeutic_area
    FROM trial_conditions
),
area_dropout AS (
    SELECT
        a.therapeutic_area,
        COUNT(*) AS eligible_trials,
        AVG(p.dropout_rate) AS avg_dropout_rate
    FROM participant_flow p
    JOIN trial_area a ON p.nct_id = a.nct_id
    WHERE p.dropout_eligible_flag = 1
      AND p.dropout_rate BETWEEN 0 AND 1
      AND a.therapeutic_area <> 'Other'
    GROUP BY a.therapeutic_area
    HAVING COUNT(*) >= 20
),
ranked AS (
    SELECT *,
        RANK() OVER (
            ORDER BY avg_dropout_rate DESC
        ) AS dropout_rank
    FROM area_dropout
)
SELECT
    dropout_rank,
    therapeutic_area,
    eligible_trials,
    ROUND(avg_dropout_rate * 100, 2) AS avg_dropout_pct
FROM ranked
WHERE dropout_rank <= 10
ORDER BY dropout_rank, therapeutic_area;