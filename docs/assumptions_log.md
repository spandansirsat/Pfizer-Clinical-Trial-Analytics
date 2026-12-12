\# Project Assumptions Log



Date: 7 December 2026.







Data source: ClinicalTrials.gov API.







Dataset: 10,218 unique Phase II, II/III and III interventional trials from 2010 onwards.







Extraction: Pagination stopped after reaching the minimum target of 10,000 eligible records.







CSV: Generated from the downloaded JSON data.







Profiling: 82 columns have more than 40% missing values.







Mentor clarification: Received on 9 December 2026 regarding the extraction method, missing-value handling, imputation and analytical requirements.



Current status: Data cleaning and transformation were completed on 10 December 2026. Final documentation and GitHub updates are in progress.



\## Mentor Clarifications - 9 December 2026



Dataset: Continue with the existing 10,218 records and CSV format.







Missing values: Drop unnecessary columns exceeding 40% null values. Retain essential non-imputable information with separate missing-value flags.







Median imputation: Use for suitable numeric fields and create imputation flags.







Enrollment duration: Use primary completion date minus start date and explicitly label it as a proxy.







Participant dropout: Set missing counts to a NULL dropout rate. Exclude invalid counts and flag inconsistent participant flow.







Date handling: Create separate date-quality flags.







Termination rate: Divide terminated, suspended and withdrawn trials by all closed trials, including completed trials.





\## Final Cleaning Decisions - 10 December 2026



\- All 10,218 unique clinical trials were retained.

\- 75 unnecessary high-null columns were removed, while 7 essential high-null columns were retained.

\- Incomplete dates containing only the year and month were assigned the first day of the month and flagged.

\- Negative durations and durations exceeding approximately 20 years were treated as invalid.

\- Phase-specific median imputation was applied to 4 enrollment values, 94 trial durations and 5 enrollment proxy durations.

\- Therapeutic area classification achieved 85.43% trial-level coverage using keyword-based mapping. A trial is considered mapped when at least one condition has a recognized therapeutic area.

\- Participant flow counts were extracted from the original JSON dataset.

\- Of 2,919 trials with participant flow information, 2,794 were eligible for dropout analysis and 125 were excluded.

\- Missing or invalid participant counts were not imputed.

\- 5,181 duplicate named site records were removed.

\- Missing geographic coordinates were retained without imputation.

\- Five relational tables containing 53 fields were generated and exported as CSV files.

\- Keyword-based classifications and participant flow quality rules may introduce classification errors or selection bias.

\- Final verification results matched the previous cleaning results after restarting the notebook.



\## Current Project Status



Week 1 data extraction, cleaning, transformation and documentation are complete. Final GitHub updates are pending before proceeding to Week 2 database development and SQL analysis.



\## Week 2 – Database and SQL Analysis (11 December 2026)



\### Database implementation

\- Created a local SQLite database containing five related tables.

\- Verified that all database row counts matched the processed CSV files.

\- Database integrity and foreign key checks passed.

\- Created an ERD documenting table relationships.

\- The database file is excluded from GitHub because it can be recreated using the schema and processed datasets.



\### SQL analysis decisions

\- Termination rate includes TERMINATED, SUSPENDED and WITHDRAWN trials divided by all closed trials, including COMPLETED trials.

\- Median enrollment excludes imputed enrollment values.

\- Time to termination uses trial duration as a proxy for TERMINATED and SUSPENDED trials, excluding imputed and invalid durations.

\- Dropout analysis includes only eligible participant-flow records.

\- Therapeutic area dropout rankings require at least 20 eligible trials and exclude the Other category.

\- Average dropout rates are calculated with equal weighting for each trial.

\- Trials associated with multiple therapeutic areas may appear in multiple categories.

\- Future trial start dates are retained but should not be interpreted as completed historical activity.



\### Validation results

\- Total trials: 10,218.

\- Closed trials: 6,089.

\- Stopped trials: 1,404.

\- Overall termination rate: 23.06%.

\- SQL and independent Pandas termination rate calculations matched.

\- All ten therapeutic area dropout rankings matched the independent Pandas calculations.

\- Eight SQL queries and eight corresponding CSV exports were generated.



\### Statistical analysis preparation

\- Completion duration dataset: 4,662 completed trials with valid, non-imputed durations.

\- Eligible dropout dataset: 2,794 trials.

\- Phase II dropout records: 1,607.

\- Phase III dropout records: 1,056.

\- Combined Phase II/III dropout records: 131.

\- Combined Phase II/III trials will be excluded from the Phase II versus Phase III hypothesis test.



\### Limitations

\- Time to termination is a proxy, not a confirmed termination date.

\- Recorded completion dates may include estimated dates.

\- Small therapeutic area sample sizes require cautious interpretation.

\- Dropout findings may be affected by participant-flow reporting and selection bias.

\- Observed associations do not establish causation.



\## Week 3 — Statistical Analysis Decisions (12 December 2026)



\- Completion duration analysis excludes imputed and invalid durations.

\- Combined Phase II/III trials are reported separately and excluded from the Phase II versus Phase III hypothesis test.

\- A significance level of 0.05 and a two-tailed hypothesis test were selected.

\- Welch's t-test was used to accommodate unequal variances.

\- The F-test is sensitive to non-normal distributions.

\- Histogram bins were set to 365 days for easier interpretation.

\- Two zero-day durations were retained after sensitivity analysis demonstrated negligible impact. Their underlying cause remains unverified.

\- Dropout means represent equally weighted trial-level rates rather than pooled participant-level rates.

\- Missing or inconsistent participant-flow records were excluded, potentially introducing selection bias.

\- Statistical associations do not establish causation.

\- Excel data connections may require updating local CSV paths when the workbook is opened on another computer.

