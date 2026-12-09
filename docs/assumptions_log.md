\# Project Assumptions Log



Date: 7 December 2026.







Data source: ClinicalTrials.gov API.







Dataset: 10,218 unique Phase II, II/III and III interventional trials from 2010 onwards.







Extraction: Pagination stopped after reaching the minimum target of 10,000 eligible records.







CSV: Generated from the downloaded JSON data.







Profiling: 82 columns have more than 40% missing values.







Pending approval: Extraction method and handling of important fields with high missing percentages.







Current status: Permanent data cleaning is paused until mentor clarification.





\## Mentor Clarifications - 9 December 2026



Dataset: Continue with the existing 10,218 records and CSV format.







Missing values: Drop unnecessary columns exceeding 40% null values. Retain essential non-imputable information with separate missing-value flags.







Median imputation: Use for suitable numeric fields and create imputation flags.







Enrollment duration: Use primary completion date minus start date and explicitly label it as a proxy.







Participant dropout: Set missing counts to a NULL dropout rate. Exclude invalid counts and flag inconsistent participant flow.







Date handling: Create separate date-quality flags.







Termination rate: Divide terminated, suspended and withdrawn trials by all closed trials, including completed trials.







