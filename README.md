\# Pfizer Clinical Trial Optimization \& Attrition Analysis



\## Project Overview



This project investigates enrollment delays, participant dropout, and early termination patterns in Phase II and Phase III clinical trials.



\## Project Objectives



\- Analyze at least 10,000 clinical trial records.

\- Investigate enrollment and completion durations.

\- Identify participant dropout patterns.

\- Examine reasons for early trial termination.

\- Develop an interactive clinical trial analytics dashboard.



\## Data Source



ClinicalTrials.gov



https://clinicaltrials.gov/



\## Tool Path



| Tool | Purpose |

|---|---|

| Python | Data extraction and cleaning |

| Jupyter Notebook | Data processing and analysis |

| Pandas | Data transformation |

| Requests | API data extraction |

| SQLAlchemy | Database connectivity |

| SQLite | Database storage |

| DB Browser for SQLite | SQL analysis |

| Microsoft Excel | Statistical analysis |

| Power BI | Interactive dashboard |

| Git and GitHub | Version control |





\## Dataset Summary



| Metric | Result |

|---|---:|

| Total clinical trials | 10,218 |

| Phase II trials | 5,994 |

| Phase II/III trials | 715 |

| Phase III trials | 3,509 |

| Therapeutic area mapping coverage | 85.43% |

| Processed tables | 5 |

| Total processed fields | 53 |

| Clinical trial site records | 201,934 |

| Countries represented | 143 |

| Trials eligible for dropout analysis | 2,794 |



\## Database and SQL Analysis



| Metric | Result |

|---|---:|

| Database tables | 5 |

| Total database records across tables | 233,745 |

| Active trials | 2,064 |

| Completed trials | 4,685 |

| Stopped trials | 1,404 |

| Closed trials | 6,089 |

| Overall termination rate | 23.06% |

| SQL analytical queries | 8 |

| SQL result exports | 8 |

| Statistical dataset exports | 2 |

| Valid completion duration records | 4,662 |

| Eligible dropout records | 2,794 |



Database integrity, foreign key checks and row count validations passed. Independent Pandas calculations matched the SQL termination rate and therapeutic area dropout rankings.



\## Project Status





\- \[x] Week 1: Data extraction, cleaning and transformation.

\- \[x] Week 2: Database development and SQL analysis.

\- \[ ] Week 3: Statistical analysis and findings.

\- \[ ] Week 4: Power BI dashboard and final presentation.



\## Project Documentation



\- \[Data Dictionary](docs/data\_dictionary.md)

\- \[Assumptions Log](docs/assumptions\_log.md)

\- \[Column Cleaning Log](docs/column\_cleaning\_log.csv)

\- \[Data Dictionary Profile](docs/data\_dictionary\_profile.csv)

\- \[Evidence Screenshots](docs/evidence/)



\- \[Database ERD](docs/erd.png)

\- \[Database Schema](sql/schema.sql)

\- \[SQL Queries](sql/)



\## Important Notes



Enrollment duration is calculated as a proxy using the trial start date and primary completion date.



This is an educational case study using publicly available ClinicalTrials.gov data across multiple sponsors, not exclusively Pfizer clinical trials.



Large raw data files are stored locally and excluded from the GitHub repository.



\## Tools and References



ChatGPT was used for learning, technical guidance, code and SQL examples, troubleshooting, validation guidance and documentation drafting. The author executed the analysis locally and reviewed the outputs. AI-assisted work is disclosed in accordance with the traineeship requirements.



\## Week 3 — Statistical Analysis



Statistical analysis was performed using Microsoft Excel, dynamic array formulas and the Analysis ToolPak.



| Metric | Result |

|---|---:|

| Completed trials analyzed | 4,662 |

| Eligible dropout records | 2,794 |

| Mean completion duration | 1,001.40 days |

| Median completion duration | 783 days |

| Phase II mean dropout | 27.43% |

| Phase III mean dropout | 26.39% |

| Mean dropout difference | 1.04 percentage points |

| F-test two-tailed p-value | 0.004308 (approx.) |

| Welch's t-test p-value | 0.409098 |



\### Key Findings



\- Completion durations follow a right-skewed distribution.

\- Phase II has the highest observed mean completion duration.

\- No statistically significant difference in average dropout rates was detected between Phase II and Phase III at the 5% significance level.

\- Excluding two zero-day durations had a negligible impact on the overall mean.



\### Week 3 Deliverables



\- \[Statistical Analysis Workbook](excel/statistical\_analysis.xlsx)

\- \[Statistical Findings Memo](docs/findings\_memo.md)

\- \[Descriptive Statistics Evidence](docs/evidence/w3\_descriptives.png)

\- \[Histogram Evidence](docs/evidence/w3\_histogram.png)

\- \[Hypothesis Testing Evidence](docs/evidence/w3\_ttest.png)



\## Author



Spandan Sirsat

