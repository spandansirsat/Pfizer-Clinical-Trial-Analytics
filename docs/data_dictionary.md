# Clinical Trial Analytics - Data Dictionary

## Data Source

ClinicalTrials.gov API

## Processed Tables

### trials

Total rows: 10218

|Column|Data type|Missing %|Description|
|-|-|-:|-|
|nct\_id|str|0.0|Unique clinical trial identifier; primary key|
|title|str|0.0|Brief clinical trial title|
|phase\_std|str|0.0|Standardized trial phase|
|status|str|0.0|Overall recruitment or trial status|
|sponsor\_class|str|0.0|Sponsor organization category|
|enrollment|float64|0.0|Participant enrollment count, including flagged imputed values|
|enrollment\_type|str|0.04|Actual or estimated enrollment|
|start\_date|datetime64\[us]|0.0|Trial start date|
|primary\_completion\_date|datetime64\[us]|0.05|Primary outcome data collection completion date|
|completion\_date|datetime64\[us]|0.92|Overall study completion date|
|trial\_duration\_days|float64|0.06|Days between start and completion|
|enrollment\_duration\_days|float64|0.01|Proxy duration from start to primary completion|
|duration\_imputed|int64|0.0|Flag for imputed trial duration|
|enrollment\_duration\_imputed|int64|0.0|Flag for imputed proxy duration|
|enrollment\_imputed\_flag|int64|0.0|Flag for imputed enrollment count|
|has\_results|bool|0.0|Whether results have been posted|
|intervention\_type|str|0.0|Combined distinct intervention types|
|start\_date\_type|str|22.53|Actual or estimated start date|
|primary\_completion\_date\_type|str|0.05|Actual or estimated primary completion date|
|completion\_date\_type|str|0.94|Actual or estimated completion date|
|start\_date\_day\_assumed\_flag|int64|0.0|Start date day assumed as first of month|
|primary\_completion\_date\_day\_assumed\_flag|int64|0.0|Primary completion day assumed|
|completion\_date\_day\_assumed\_flag|int64|0.0|Completion day assumed|
|trial\_duration\_days\_invalid\_flag|int64|0.0|Invalid trial duration detected|
|enrollment\_duration\_days\_invalid\_flag|int64|0.0|Invalid proxy duration detected|

### trial\_conditions

Total rows: 17270

|Column|Data type|Missing %|Description|
|-|-|-:|-|
|nct\_id|str|0.0|Trial identifier linking to the trials table|
|condition\_clean|str|0.0|Cleaned medical condition name|
|therapeutic\_area|str|0.0|Therapeutic category assigned through keyword mapping|

### sites

Total rows: 201934

|Column|Data type|Missing %|Description|
|-|-|-:|-|
|nct\_id|str|0.0|Trial identifier linking to the trials table|
|facility|str|5.7|Clinical trial facility name|
|city|str|0.0|City of the trial site|
|country|str|0.0|Country of the trial site|
|latitude|float64|2.61|Reported geographic latitude|
|longitude|float64|2.61|Reported geographic longitude|

### participant\_flow

Total rows: 2919

|Column|Data type|Missing %|Description|
|-|-|-:|-|
|nct\_id|str|0.0|Unique trial identifier linking to the trials table|
|started|float64|0.03|Participants who started the first period|
|completed|float64|0.03|Participants who completed the final period|
|number\_of\_periods|int64|0.0|Number of reported participant flow periods|
|units\_reported\_flag|int64|0.0|Additional unit-based reporting detected|
|missing\_count\_flag|int64|0.0|STARTED or COMPLETED count missing|
|zero\_started\_flag|int64|0.0|STARTED count equals zero|
|invalid\_count\_flag|int64|0.0|Negative counts or completed exceeds started|
|count\_quality\_issue\_flag|int64|0.0|At least one participant count quality issue|
|period\_inconsistency\_flag|int64|0.0|Inconsistent participant counts within a period|
|group\_inconsistency\_flag|int64|0.0|Inconsistent participant counts or group identifiers|
|transition\_issue\_flag|int64|0.0|Potential inconsistency between consecutive periods|
|dropout\_eligible\_flag|int64|0.0|Trial eligible for dropout analysis|
|dropout\_rate|float64|4.28|Proportion calculated as 1 − completed / started for eligible trials|

### termination\_reasons

Total rows: 1404

|Column|Data type|Missing %|Description|
|-|-|-:|-|
|nct\_id|str|0.0|Unique trial identifier linking to the trials table|
|why\_stopped\_raw|str|7.55|Original reported reason for stopping|
|reason\_category|str|7.55|Standardized stopping reason category|
|stop\_reason\_missing\_flag|int64|0.0|Stopping reason unavailable|
|stop\_reason\_overlap\_flag|int64|0.0|Multiple reason categories matched|







\## Table Relationships



All tables are connected using nct\_id.



&#x20;                    trials

&#x20;               PK: nct\_id

&#x20;               10,218 rows

&#x20;                    |

&#x20;      +-------------+-------------+

&#x20;      |                           |

&#x20;  One-to-Many                 One-to-Many

&#x20;      |                           |

&#x20;trial\_conditions                 sites

&#x20;FK: nct\_id                   FK: nct\_id

&#x20;17,270 rows                  201,934 rows





&#x20;                    trials

&#x20;               PK: nct\_id

&#x20;                    |

&#x20;      +-------------+-------------+

&#x20;      |                           |

&#x20; One-to-Zero-or-One      One-to-Zero-or-One

&#x20;      |                           |

&#x20;participant\_flow         termination\_reasons

&#x20;FK: nct\_id                  FK: nct\_id

&#x20;2,919 rows                  1,404 rows





PK = Primary Key

FK = Foreign Key







\## Cleaning Decisions and Limitations



\### Cleaning Summary



\- Original dataset: 10,218 trials and 137 columns.

\- Columns with more than 40% missing values: 82.

\- Columns removed: 75.

\- Important high-null columns retained: 7.

\- Duplicate trial IDs identified: 0.

\- Enrollment values imputed: 4.

\- Trial duration values imputed: 94.

\- Enrollment proxy duration values imputed: 5.

\- Therapeutic area mapping coverage: 85.43% of trials.

\- Duplicate named site records removed: 5,181.

\- Trials with participant flow information: 2,919.

\- Trials eligible for dropout analysis: 2,794.

\- Participant flow records excluded from dropout analysis: 125.

\- Total processed tables: 5.

\- Total processed fields: 53.



\### Cleaning Decisions



1\. Columns containing more than 40% missing values were removed unless required for important analytical objectives.



2\. Dates containing only the year and month were standardized by assuming the first day of the month. These assumptions were recorded using flags.



3\. Negative durations and durations exceeding approximately 20 years were treated as invalid.



4\. Eligible missing numerical values were imputed using phase-specific medians. Imputed values were identified using separate flags.



5\. Trial phases were standardized into PHASE2, PHASE2\_3 and PHASE3.



6\. Medical condition names were cleaned and mapped to therapeutic areas using keyword-based classification.



7\. Stopping reasons were classified using regular expressions and keyword-based rules.



8\. Missing or inconsistent participant flow counts were not replaced with zero. Invalid records were excluded from dropout calculations.



9\. Duplicate named site records were removed. Identical unnamed site records were retained because they could represent different facilities.



10\. Binary flags use 1 to indicate Yes and 0 to indicate No.



\### Analytical Limitations



\- Enrollment duration is calculated as a proxy using the trial start date and primary completion date. It does not represent actual recruitment duration.

\- Estimated dates and enrollment counts may differ from actual values.

\- Imputed values must be excluded from statistical calculations where required.

\- Therapeutic area and stopping reason classifications are keyword-based and may contain classification errors.

\- Trials can belong to multiple therapeutic areas.

\- Dropout analysis is limited to trials with eligible participant flow information and may not represent the entire dataset.

\- Reported geographic coordinates may represent city-level locations rather than exact clinical trial facilities.

\- Missing geographic coordinates were retained without imputation.

\- The dataset represents a selected sample of ClinicalTrials.gov records rather than the complete population of eligible trials.

\- Observed statistical relationships do not establish causation.



\### Supporting Documentation



\- column\_cleaning\_log.csv: Records high-null columns, missing percentages, cleaning decisions and reasons.

\- data\_dictionary\_profile.csv: Contains column names, data types, missing counts and missing percentages for all 53 processed fields.





