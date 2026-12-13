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



\## Additional Data Processing Assumptions



\- The extracted dataset is a subset of the ClinicalTrials.gov registry and is not assumed to be a statistically representative random sample.

\- The dataset contains trials from multiple sponsors and is not restricted to Pfizer-sponsored studies.

\- Combined Phase II/III trials are maintained as a separate phase category.

\- Recorded zero enrollment values were retained rather than treated as missing.

\- Enrollment values may represent actual or estimated participant counts.

\- Essential high-null fields were retained where required for downstream analysis.

\- Unmapped therapeutic conditions were classified as Other.

\- Therapeutic area classifications are based on keyword matching and have not been clinically validated.

\- Termination reasons were classified using rule-based keyword and regular expression matching.

\- Where multiple termination reason categories matched, predefined classification priorities were applied.

\- Missing termination reasons were retained as a separate category.

\- For participant flow containing multiple periods, STARTED counts from the first period and COMPLETED counts from the final period were used.

\- Participant counts were aggregated across reported groups.

\- Records with zero starting participants, missing counts, completed counts exceeding starting counts, inconsistent participant flow or incompatible reporting units were excluded from dropout analysis.

\- Valid dropout rates range from 0 to 1 inclusive.

\- Participant flow aggregation assumes reasonable continuity between reporting periods, which cannot always be independently established.

\- Duplicate unnamed site records were retained where distinct facilities could not be reliably identified.

\- Missing geographic coordinates were not replaced with invented locations.

\- Geographic coordinates may represent approximate city-level locations rather than exact facility locations.



\## Week 4 - Power BI and Dashboard Decisions (13 December 2026)



\### KPI definitions



\- Total trials are counted using unique clinical trial identifiers.

\- Active trials include RECRUITING, ACTIVE\_NOT\_RECRUITING and ENROLLING\_BY\_INVITATION statuses.

\- Completed trials include records with COMPLETED status.

\- Stopped trials include TERMINATED, SUSPENDED and WITHDRAWN statuses.

\- Other trial statuses are not included in the active, completed or stopped KPI categories.

\- Closed trials consist of completed and stopped trials.

\- Termination rate is calculated as stopped trials divided by closed trials.

\- Average enrollment duration is a proxy based on primary completion date minus trial start date.

\- Average dropout rates are calculated using eligible trial-level rates with equal weighting.

\- Missing dropout rates are excluded rather than interpreted as zero.



\### Dashboard design and filtering



\- Five processed tables were imported into Power BI.

\- The trials table serves as the central analytical table.

\- Relationships support filtering across therapeutic areas, participant flow, termination reasons and trial sites.

\- Therapeutic area dropout rankings require at least 20 eligible trials and exclude the Other category.

\- Rankings are based on unrounded average dropout rates.

\- Displayed percentages are rounded for readability.

\- Formatted KPI display measures are used for presentation while underlying numeric measures are retained.

\- Phase, therapeutic area, intervention type and sponsor classification are available as dashboard filters.

\- The hypothesis test annotation represents the full eligible statistical dataset and does not dynamically recalculate when dashboard filters change.

\- Drill-down functionality supports exploration by phase, therapeutic area and intervention type.



\### Geographic analysis



\- Country-level trial counts use unique clinical trial identifiers rather than raw site record counts.

\- A multinational trial may be counted in multiple countries.

\- Country-level trial counts should not be summed to calculate the global unique trial count.

\- Country-level termination rates use stopped trials divided by closed trials associated with the selected country.

\- Countries with small numbers of closed trials may display extreme termination rates.

\- Country-level termination rates should not be interpreted as evidence of national clinical trial performance or causation.

\- The geographic visualization represents registered trial locations rather than participant population density.



\### Time trend interpretation



\- The extraction represents a snapshot of a live clinical trial registry.

\- The 2026 annual trial count represents a partial reporting year.

\- Future start dates in 2027 and 2028 represent planned trial activity.

\- Lower future-year counts should not be interpreted as evidence of a decline in actual clinical trial activity.



\### Dashboard validation



\- Independent SQL calculations matched the Power BI values for total, active, completed and stopped trials and the overall termination rate.

\- The average enrollment duration proxy was independently cross-checked against SQL.

\- The United States trial count of 4,087 and termination rate of 26.39% matched independent SQL calculations.

\- Phase and therapeutic area slicers and dashboard drill-down functionality were tested.

\- Validation screenshots are retained in docs/evidence.



\## Final Project and Submission Decisions (13 December 2026)



\- The four planned analytical milestones were completed on an accelerated schedule.

\- Git commit dates reflect actual development activity rather than an artificial four-week distribution.

\- The minimum numerical requirement of 15 commits was achieved.

\- Large raw data files and the local SQLite database are excluded from version control.

\- Processed datasets, database schema, notebooks and SQL exports are included in the submission.

\- Repeating the API extraction may produce different results because ClinicalTrials.gov is a live registry.

\- Local file paths may require adjustment when opening the Excel workbook or Power BI dashboard on another computer.

\- A complete fresh end-to-end rebuild has not been independently verified.

\- SQL comment compliance has not been fully verified.

\- AI assistance is disclosed in the README.

\- Final findings are intended for educational and exploratory analytical purposes, not clinical decision-making.



\## Final Project Status



All four planned analytical milestones have been completed. The project is prepared for final submission and evaluator review, subject to the documented limitations.

