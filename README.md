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

\- \[x] Week 3: Statistical analysis and findings.

\- \[x] Week 4: Power BI dashboard and final presentation.



The four planned analytical milestones were completed on an accelerated schedule in December 2026. Git commit dates reflect the actual development timeline.## Project Documentation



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



ChatGPT was used extensively for technical guidance, Python and SQL code examples, troubleshooting, statistical interpretation, dashboard development guidance, validation procedures, documentation drafting and presentation template and content preparation.



The author executed the analysis locally, reviewed the outputs, assembled the dashboard and presentation, and performed the documented validation checks.



Data source: ClinicalTrials.gov, U.S. National Library of Medicine.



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



\## Week 4 — Power BI Dashboard and Final Presentation



An interactive three-page Power BI dashboard was developed using the five processed clinical trial tables.



\### Dashboard Pages



1\. Executive Overview — KPI cards, clinical trial status, annual study-start trends and interactive slicers.

2\. Attrition and Termination — therapeutic area dropout rankings, phase comparisons, termination reasons and interactive drill-downs.

3\. Global Sites — geographical trial distribution, country-level trial counts and termination rates.



\### Final Key Findings



| Metric | Result |

|---|---:|

| Total clinical trials | 10,218 |

| Active trials | 2,064 |

| Completed trials | 4,685 |

| Stopped trials | 1,404 |

| Overall termination rate | 23.06% |

| Average enrollment duration proxy | 851.26 days |

| Average completion duration | 1,001.40 days |

| Average participant dropout rate | 27.09% |

| Oncology dropout rate | 40.66% |

| Enrollment-related stopped trials | 391 |

| United States unique trials | 4,087 |

| United States termination rate | 26.39% |



\### Analytical Insights



\- Oncology recorded the highest average dropout rate among eligible therapeutic areas.

\- Enrollment and accrual difficulties accounted for 27.85% of stopped trials and were the largest specifically classified termination reason.

\- No statistically significant difference in mean dropout rates was detected between Phase II and Phase III trials.

\- Completion durations showed a positively skewed distribution.

\- The United States had the highest unique clinical trial count in the dataset.



\### Dashboard Validation



Independent SQL calculations matched the Power BI trial counts and overall termination rate.



The United States country-level trial count and termination rate were independently reconciled with SQL.



Phase and therapeutic area slicers and interactive drill-down functionality were tested.



\### Week 4 Deliverables



\- \[Power BI Dashboard](dashboard/clinical\_trial\_analytics.pbix)

\- \[Final Presentation PDF](docs/final\_presentation.pdf)

\- \[Executive Overview](docs/evidence/w4\_page1.png)

\- \[Attrition and Termination](docs/evidence/w4\_page2.png)

\- \[Global Sites](docs/evidence/w4\_page3.png)

\- \[Filtered Dashboard](docs/evidence/w4\_filtered\_view.png)

\- \[Interactive Drill-down](docs/evidence/w4\_drilldown.png)

\- \[KPI Reconciliation](docs/evidence/w4\_kpi\_reconciliation.png)

\- \[Country-level Validation](docs/evidence/w4\_country\_validation.png)



\## Project Architecture



ClinicalTrials.gov API

→ Python extraction

→ Data cleaning and transformation

→ Processed CSV tables

→ SQLite database

→ Advanced SQL analysis

→ Excel statistical analysis

→ Power BI dashboard

→ Final presentation



\## Reproducing the Analysis



\### Prerequisites



\- Python 3.12

\- Jupyter Notebook

\- Microsoft Excel with Analysis ToolPak

\- Power BI Desktop

\- Git



Install the Python dependencies:



&#x20;   pip install -r requirements.txt



Launch Jupyter Notebook:



&#x20;   jupyter notebook



Run the notebooks in the following order:



1\. notebooks/01\_extract.ipynb

2\. notebooks/02\_clean\_transform.ipynb

3\. notebooks/03\_load\_database.ipynb

4\. notebooks/04\_sql\_analysis.ipynb



The extraction notebook retrieves data from the ClinicalTrials.gov API.



The cleaning notebook generates the processed CSV tables.



The database notebook creates and populates the SQLite database.



The SQL analysis notebook generates analytical and statistical exports.



Open the Excel statistical workbook and Power BI dashboard to review the results.



Power BI data source paths may need to be updated when opening the dashboard on another computer.



\## Data Extraction Details



\- Source: https://clinicaltrials.gov/

\- API: https://clinicaltrials.gov/api/v2/studies

\- Extraction date: 4 December 2026.

\- Study type: Interventional.

\- Phases: Phase II, Phase II/III and Phase III.

\- Study start dates: January 2010 onward.

\- Extracted dataset: 10,218 unique clinical trials.



ClinicalTrials.gov is a live registry. Repeating the extraction at a later date may produce different results.



\## Project Limitations



\- The dataset represents a subset of publicly registered clinical trials.

\- Participant-flow data is available for only a subset of trials.

\- Enrollment duration is a proxy rather than actual recruitment duration.

\- Some registry dates are estimated or incomplete.

\- Keyword-based classifications may introduce categorization errors.

\- Trials can belong to multiple therapeutic areas and countries.

\- Country-level termination rates may be unstable for small samples.

\- The analysis identifies statistical associations rather than causal relationships.



\## Recommendations



\- Strengthen recruitment feasibility assessments.

\- Investigate retention challenges in high-dropout therapeutic areas.

\- Monitor enrollment-related operational risks.

\- Use historical duration benchmarks to support trial planning.

\- Improve data completeness and reporting consistency.



\## Author



Spandan Sirsat

