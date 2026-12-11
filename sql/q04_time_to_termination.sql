-- Average time-to-termination proxy by phase and area
WITH trial_area AS (
    SELECT DISTINCT nct_id, therapeutic_area
    FROM trial_conditions
),
stopped AS (
    SELECT
        t.nct_id,
        t.phase_std,
        a.therapeutic_area,
        t.trial_duration_days AS days_to_stop
    FROM trials t
    JOIN trial_area a ON t.nct_id = a.nct_id
    WHERE t.status IN ('TERMINATED', 'SUSPENDED')
      AND t.duration_imputed = 0
      AND t.trial_duration_days_invalid_flag = 0
      AND t.trial_duration_days > 0
)
SELECT
    phase_std,
    therapeutic_area,
    COUNT(*) AS stopped_trials,
    ROUND(AVG(days_to_stop), 1) AS avg_days_to_termination
FROM stopped
GROUP BY phase_std, therapeutic_area
ORDER BY avg_days_to_termination DESC;