\# Clinical Trial Optimization \& Attrition Analysis

\## Statistical Findings Memo — Week 3



\*\*Author:\*\* Spandan Sirsat  

\*\*Date:\*\* 12 December 2026  

\*\*Data Source:\*\* ClinicalTrials.gov



\### 1. Objective



To examine clinical trial completion durations and determine whether average participant dropout rates differ significantly between Phase II and Phase III clinical trials.



\### 2. Methodology



The statistical analysis was conducted using Microsoft Excel and the Analysis ToolPak.



\- Completion duration analysis included 4,662 completed trials with valid, non-imputed durations.

\- Dropout analysis included 2,794 eligible trials.

\- Hypothesis testing compared 1,607 Phase II trials with 1,056 Phase III trials.

\- The 131 combined Phase II/III trials were excluded from hypothesis testing and analyzed separately.

\- A significance level of 0.05 was used.



\### 3. Completion Duration Findings



| Metric | Result |

|---|---:|

| Mean duration | 1,001.40 days |

| Median duration | 783 days |

| Skewness | Approximately 1.44 |

| Phase II mean | 1,033.51 days |

| Phase II/III mean | 932.82 days |

| Phase III mean | 967.88 days |



The histogram indicates a positively skewed distribution. The mean exceeds the median because a subset of trials has substantially longer completion durations.



Phase II trials had the highest observed average completion duration. However, this descriptive comparison does not establish that trial phase causes longer durations.



A sensitivity analysis identified two zero-day durations, representing approximately 0.043% of the sample. Excluding these records increased the mean to 1,001.83 days. Both records were retained because their impact was negligible.



\### 4. Dropout Rate Hypothesis Testing



\*\*Null hypothesis:\*\* Mean dropout rates are equal between Phase II and Phase III.



\*\*Alternative hypothesis:\*\* Mean dropout rates differ between the two phases.



The F-test indicated unequal variances, with an approximate two-tailed p-value of 0.004308. Welch's two-sample t-test was therefore used.



| Statistic | Result |

|---|---:|

| Phase II mean dropout | 27.43% |

| Phase III mean dropout | 26.39% |

| Mean difference | 1.04 percentage points |

| t-statistic | 0.825628 |

| Degrees of freedom | 2,381 |

| Two-tailed p-value | 0.409098 |

| Significance level | 0.05 |



\*\*Decision:\*\* Fail to reject the null hypothesis.



The observed difference is not statistically significant at the 5% significance level. This does not establish that the population means are identical.



\### 5. Business Implications and Recommendations



\- Report both mean and median completion durations to account for the right-skewed distribution.

\- Investigate unusually long trials to identify potential operational challenges.

\- Avoid using trial phase alone as the basis for dropout risk assessment.

\- Explore therapeutic area, enrollment characteristics and termination reasons as additional factors.

\- Improve participant-flow reporting and data-quality monitoring.



\### 6. Limitations



\- The dataset represents a subset of ClinicalTrials.gov records and is not restricted to Pfizer-sponsored trials.

\- Dropout analysis excludes trials with missing or inconsistent participant-flow information, potentially introducing selection bias.

\- Completion durations may include estimated dates and dates with limited precision.

\- The F-test is sensitive to departures from normality.

\- The analysis is observational and cannot establish causal relationships.

\- The underlying cause of the two zero-day durations remains unverified.



\### 7. Conclusion



Clinical trial completion durations exhibit substantial variability and a right-skewed distribution. Although Phase II trials showed slightly higher average dropout rates than Phase III trials, the difference was not statistically significant.



Further investigation of therapeutic areas and operational characteristics is recommended to better understand clinical trial attrition.



\### Supporting Evidence



\- Excel workbook: `excel/statistical\_analysis.xlsx`

\- Descriptive statistics: `docs/evidence/w3\_descriptives.png`

\- Histogram: `docs/evidence/w3\_histogram.png`

\- Hypothesis testing: `docs/evidence/w3\_ttest.png`



