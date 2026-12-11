-- Count clinical trials by phase and status
SELECT phase_std,
       status,
       COUNT(*) AS trial_count
FROM trials
GROUP BY phase_std, status
ORDER BY phase_std, status;