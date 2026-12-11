-- Calculate median enrollment by therapeutic area
WITH trial_area AS (
    SELECT DISTINCT nct_id, therapeutic_area
    FROM trial_conditions
),
ordered AS (
    SELECT
        a.therapeutic_area,
        t.enrollment,
        ROW_NUMBER() OVER (
            PARTITION BY a.therapeutic_area
            ORDER BY t.enrollment
        ) AS rn,
        COUNT(*) OVER (
            PARTITION BY a.therapeutic_area
        ) AS n
    FROM trials t
    JOIN trial_area a ON t.nct_id = a.nct_id
    WHERE t.enrollment IS NOT NULL
      AND t.enrollment_imputed_flag = 0
)
SELECT
    therapeutic_area,
    MAX(n) AS trial_count,
    ROUND(AVG(enrollment), 2) AS median_enrollment
FROM ordered
WHERE rn IN ((n + 1) / 2, (n + 2) / 2)
GROUP BY therapeutic_area
ORDER BY median_enrollment DESC;