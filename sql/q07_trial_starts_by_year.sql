-- Calculate annual and cumulative trial starts
WITH yearly_trials AS (
    SELECT
        CAST(strftime('%Y', start_date) AS INTEGER)
            AS start_year,
        COUNT(*) AS annual_trials
    FROM trials
    WHERE start_date IS NOT NULL
    GROUP BY start_year
)
SELECT
    start_year,
    annual_trials,
    SUM(annual_trials) OVER (
        ORDER BY start_year
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS cumulative_trials
FROM yearly_trials
ORDER BY start_year;