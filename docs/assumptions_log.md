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





