# Bank Loan Portfolio Analysis Using SQL

## 1. Project Overview

This project analyses historical LendingClub accepted-loan data using PostgreSQL to understand loan portfolio performance, funding patterns, borrower credit risk, repayment behaviour and outstanding principal.

The analysis uses a selected sample of 100,000 loan records from LendingClub's historical accepted-loan dataset covering 2007–2018.

Using SQL techniques such as aggregations, Common Table Expressions (CTEs), window functions, conditional aggregation and date functions, the project investigates key lending and credit-risk metrics.

The objective is to transform raw loan-level data into meaningful business insights that can help understand portfolio composition, repayment patterns and credit-risk exposure.


## 2. Project Objectives

The primary objectives of this project are:

1. Analyse annual loan issuance and funding trends.
2. Evaluate funding distribution across different loan grades.
3. Identify credit-risk patterns by loan grade, loan purpose and loan term.
4. Examine principal repayments, interest collections and recovery amounts.
5. Analyse outstanding principal and portfolio exposure across loan grades.
6. Compare loan performance across different issue-year cohorts.
7. Apply SQL techniques to solve practical financial and business problems.


## 3. Dataset Description

The project uses the LendingClub Accepted Loans historical dataset covering the period from 2007 to 2018 Q4.

The original dataset contains historical loan-level information about borrowers, loan characteristics, funding amounts, repayment activity and loan performance.

For this project, a sample of 100,000 records was extracted from the accepted-loan dataset.

### Dataset Information

| Attribute                  | Description                                     |
|---                         |---                                              |
| Data Source                | LendingClub Accepted Loans Dataset              |
| Time Period                | 2007–2018 Q4                                    |
| Original Dataset           | Approximately 2.2 million accepted-loan records |
| Selected Sample            | 100,000 loan records                            |
| Number of Selected Columns | 29                                              |
| File Format                | CSV                                             |
| Database                   | PostgreSQL                                      |

### Key Data Attributes

The selected dataset includes the following categories of information:

- **Loan Information:** Loan ID, loan amount, funded amount, loan term and loan purpose.
- **Credit Risk Information:** Loan grade, sub-grade, FICO score range, debt-to-income ratio and previous delinquencies.
- **Borrower Information:** Employment length, home ownership and verification status.
- **Repayment Information:** Total payments, principal received, interest received, late fees and outstanding principal.
- **Recovery Information:** Recoveries and collection recovery fees.

The dataset was imported into PostgreSQL for data exploration, quality assessment and business analysis.


## 4. Tools & Technologies

The following tools and technologies were used to develop this project:

| Tool / Technology    | Purpose                                                         |
|---                   |---                                                              |
| PostgreSQL           | Relational database management and SQL analysis                 |
| pgAdmin 4            | Database administration and query execution                     |
| Microsoft Excel 2021 | Dataset preparation and sampling                                |
| SQL                  | Data exploration, aggregation, joins, CTEs and window functions |
| Visual Studio Code   | SQL script organisation and project documentation               |
| Git & GitHub         | Version control and project publishing                          |


## 5. Data Preparation & Sampling Methodology

The original LendingClub Accepted Loans dataset contained approximately 2.2 million records. Due to its large size, a smaller sample was extracted for practical analysis and database performance.

### Data Preparation Process

1. Downloaded the historical LendingClub Accepted Loans dataset covering 2007–2018 Q4.
2. Selected the accepted-loan dataset for analysis. The rejected-loan dataset was excluded.
3. Used Microsoft Excel 2021 (64-bit) with Power Query to prepare the data.
4. Retained 29 relevant columns for financial and credit-risk analysis.
5. Removed the `member_id` column, which was blank, and the `emp_title` column, which contained free-text employment information.
6. Added an index column and created a sampling condition using `Number.Mod([Index], 22) = 0`.
7. Filtered the resulting records and retained the first 100,000 rows.
8. Removed the temporary sampling columns and exported the prepared dataset as a CSV file.
9. Imported the CSV file into PostgreSQL for further analysis.

### Sampling Method

A systematic sampling approach was used, selecting every 22nd row from the original dataset before retaining 100,000 records.

**Important:** This is a systematic sample, not a random sample. If the original dataset's row ordering contains patterns, the sampling method may introduce selection bias. Therefore, the results should not be assumed to represent the entire LendingClub loan portfolio.

### Year-wise Sample Distribution

| Year      | Number of Sampled Loans |
|---        |---:                     |
| 2007      | 27                      |
| 2008      | 109                     |
| 2009      | 240                     |
| 2010      | 569                     |
| 2011      | 988                     |
| 2012      | 2,426                   |
| 2013      | 6,128                   |
| 2014      | 10,710                  |
| 2015      | 19,141                  |
| 2016      | 16,987                  |
| 2017      | 20,163                  |
| 2018      | 22,512                  |
| **Total** | **100,000**             |


## 6. Database Setup & Data Quality Assessment

### Database Setup

PostgreSQL was used to store and analyse the prepared loan dataset.

A database named `bank_loan_analysis` was created, and the CSV file containing 100,000 loan records was imported into a table named `raw_loan_data`.

The table contains 29 columns covering loan characteristics, borrower information, credit-risk attributes and repayment details.

### Data Quality Assessment

Several SQL-based data-quality checks were performed before conducting the business analysis.

#### Data Quality Check Results

| Data Quality Check        | Result | Status |
|---                        |---:    |---     |
| Missing issue dates       | 0      | Passed |
| Missing loan amounts      | 0      | Passed |
| Missing funded amounts    | 0      | Passed |
| Missing interest rates    | 0      | Passed |
| Missing loan statuses     | 0      | Passed |
| Duplicate loan IDs        | 0      | Passed |
| Invalid financial records | 0      | Passed |
| Date inconsistencies      | 0      | Passed |

#### Key Observations

- No missing values were detected in the five selected analytical columns.
- No duplicate loan IDs were identified.
- No non-positive values were found in the four checked financial columns: loan amount, funded amount, installment and interest rate.
- No records were identified where the last payment date preceded the loan issue date.

These checks indicate that the tested fields passed the selected data-quality validations. They do not establish that every column or record in the dataset is free from errors.


## 7. Business Analysis and Findings

### 7.1 Loan Portfolio Analysis

#### Q1. Annual Loan Portfolio Analysis

**Business Question:** How many loans were issued in each year, and how much total funding did each year receive?

### Results

| Year | Number of  Loans| Total Funded Amount (USD) |
|      |                 |                           |
|---   |---:             |---:                       |
| 2018 | 22,512          | $359,036,325              |
| 2017 | 20,163          | $301,642,750              |
| 2016 | 16,987          | $252,410,125              |
| 2015 | 19,141          | $291,186,925              |
| 2014 | 10,710          | $160,484,200              |
| 2013 | 6,128           | $90,768,925               |
| 2012 | 2,426           | $32,157,500               |
| 2011 | 988             | $12,022,900               |
| 2010 | 569             | $5,714,925                |
| 2009 | 240             | $2,291,250                |
| 2008 | 109             | $923,000                  |
| 2007 | 27              | $176,400                  |

**Note:** All figures represent the selected 100,000-loan sample, not LendingClub's complete lending portfolio.

### Key Findings

- The 2018 sample contains the highest number of loans, with 22,512 loans and approximately $359.04 million in total funding.
- Loan issuance expanded significantly from 2007 to 2018, although annual loan volumes fluctuated during the period.

### Business Interpretation

The annual figures show substantial growth in loan volume and funded amounts over the period. This indicates an expansion in lending activity within the selected dataset. However, these figures represent the 100,000-loan sample and should not be interpreted as LendingClub's complete annual lending totals.


#### Q2. Year-over-Year (YoY) Funding Growth

**Business Question:** How much did loan funding increase or decrease compared with the previous year?

### Results

| Year | Current Year Funding (USD) | Previous Year Funding (USD) | YoY Growth (%) |
|---   |---:                        |---:                         |---:            |
| 2007 | $176,400                   | —                           | —              |
| 2008 | $923,000                   | $176,400                    | 423.24%        |
| 2009 | $2,291,250                 | $923,000                    | 148.24%        |
| 2010 | $5,714,925                 | $2,291,250                  | 149.42%        |
| 2011 | $12,022,900                | $5,714,925                  | 110.38%        |
| 2012 | $32,157,500                | $12,022,900                 | 167.47%        |
| 2013 | $90,768,925                | $32,157,500                 | 182.26%        |
| 2014 | $160,484,200               | $90,768,925                 | 76.81%         |
| 2015 | $291,186,925               | $160,484,200                | 81.44%         |
| 2016 | $252,410,125               | $291,186,925                | -13.32%        |
| 2017 | $301,642,750               | $252,410,125                | 19.51%         |
| 2018 | $359,036,325               | $301,642,750                | 19.03%         |

**Note:** Funding figures represent the selected 100,000-loan sample, not LendingClub's complete lending portfolio.

### Key Findings

- The highest YoY funding growth occurred in 2008, at 423.24%, compared with 2007.
- Funding declined by 13.32% in 2016, representing the only year-over-year contraction in the displayed period.
- Funding growth recovered to 19.51% in 2017 and 19.03% in 2018.

### Business Interpretation

The results indicate that funding in the selected sample expanded rapidly during the earlier years, although the growth rate moderated over time. The decline in 2016 highlights that funding did not increase continuously. This analysis helps identify periods of expansion and contraction in the sampled loan portfolio.


#### Q3. Funding Distribution by Loan Grade

**Business Question:** Which loan grades receive the highest total funding?

### Results

| Loan Grade | Number of Loans | Total Funded Amount (USD) | Rank |
|---         |---:|---:        |---:                       |      |
| C          | 28,620          |             $431,130,975  | 1    |
| B          | 29,293          |              $415,325,775 | 2    |
| A          | 19,396          |              $284,561,425 | 3    |
| D          | 14,289          |              $225,582,350 | 4    |
| E          | 5,957           |              $104,090,125 | 5    |
| F          | 1,880           |               $36,597,325 | 6    |
| G          | 565             |               $11,527,250 | 7    |

**Note:** Funding amounts represent the selected 100,000-loan sample, not LendingClub's complete lending portfolio.

### Key Findings

- Grade C received the highest total funding, approximately $431.13 million, followed by Grade B at $415.33 million.
- Grades B and C together account for approximately 56.1% of the total funded amount in the sample.
- Grade G received the lowest funding, approximately $11.53 million.

### Business Interpretation

The funding distribution shows that Grades B and C account for a substantial share of the sampled loan portfolio. Grade C ranks first in total funding despite having fewer loans than Grade B, indicating a higher aggregate funded amount across its loans. This highlights how funding distribution varies across borrower risk grades.


### 7.2 Credit Risk Analysis

#### Q4. Charge-off Rate by Loan Grade

**Business Question:** Which loan grades have the highest charge-off rates?

#### Results

| Loan Grade | Charged-off Loans | Fully Paid Loans | Charge-off Rate (%) |
|---         |---:               |---:              |---:                 |
| F          | 691               | 769              | 47.33               |
| G          | 193               | 234              | 45.20               |
| E          | 1,596             | 2,536            | 38.63               |
| D          | 2,650             | 6,241            | 29.81               |
| C          | 3,737             | 13,040           | 22.27               |
| B          | 2,335             | 14,988           | 13.48               |
| A          | 651               | 9,930            | 6.15                |

**Note:** Charge-off rates are calculated using loans classified as either Charged Off or Fully Paid, including the corresponding credit-policy-exception statuses. Results represent the selected 100,000-loan sample.

#### Key Findings

- Grade F has the highest charge-off rate at 47.33%, followed by Grade G at 45.20%.
- Grade A has the lowest charge-off rate at 6.15%.
- Grade F's charge-off rate is approximately 7.7 times that of Grade A.

#### Business Interpretation

The results indicate a strong association between loan grades and credit risk within the sample. Lower-rated grades, particularly F and G, exhibit substantially higher charge-off rates than higher-rated grades such as A and B. This suggests that loan grades can be useful indicators of borrower credit risk.


### Q5. Charge-off Rate by Loan Purpose

**Business Question:** Which loan purposes have the highest charge-off rates?

#### Results

| Loan Purpose        | Charged-off Loans | Fully Paid Loans | Charge-off Rate (%) |
|---                  |---:               |---:              |---:                 |
| Small Business      | 208               | 469              | 30.72               |
| Moving              | 104               | 307              | 25.30               |
| Medical             | 144               | 506              | 22.15               |
| Renewable Energy    | 11                | 39               | 22.00               |
| Debt Consolidation  | 7,296             | 27,205           | 21.15               |
| Other               | 688               | 2,715            | 20.22               |
| Educational         | 4                 | 16               | 20.00               |
| Major Purchase      | 240               | 1,056            | 18.52               |
| Home Improvement    | 728               | 3,208            | 18.50               |
| Vacation            | 68                | 304              | 18.28               |
| House               | 57                | 263              | 17.81               |
| Credit Card         | 2,192             | 10,990           | 16.63               |
| Car                 | 100               | 574              | 14.84               |
| Wedding             | 13                | 86               | 13.13               |

**Note:** Charge-off rates are calculated using loans classified as either Charged Off or Fully Paid, including the corresponding credit-policy-exception statuses. Results represent the selected 100,000-loan sample.

#### Key Findings

- Small business loans have the highest charge-off rate at 30.72%, followed by moving loans at 25.30%.
- Wedding loans have the lowest charge-off rate at 13.13%.
- Debt consolidation accounts for the largest number of charged-off loans, with 7,296 cases, despite having a lower charge-off rate of 21.15% than small business loans.

#### Business Interpretation

The results indicate that charge-off rates differ across loan purposes. Small business loans show the highest observed charge-off rate, suggesting comparatively higher credit risk within this sample. However, loan purpose alone does not establish the cause of default. Categories with very small loan counts, such as educational and renewable energy loans, should be interpreted cautiously.


### Q6. Charge-off Rate by Loan Term

**Business Question:** How does loan term (36 months vs. 60 months) relate to charge-off rates?

#### Results

| Loan Term | Charged-off Loans | Fully Paid Loans | Charge-off Rate (%) |
|---        |---:               |---:              |---:                 |
| 60 Months | 4,698             | 9,864            | 32.26               |
| 36 Months | 7,155             | 37,874           | 15.89               |

**Note:** Charge-off rates are calculated using loans classified as either Charged Off or Fully Paid, including the corresponding credit-policy-exception statuses. Results represent the selected 100,000-loan sample.

#### Key Findings

- 60-month loans have a charge-off rate of 32.26%, compared with 15.89% for 36-month loans.
- The observed charge-off rate for 60-month loans is approximately 2.03 times that of 36-month loans.
- Although 36-month loans have a higher number of charged-off loans, their charge-off rate is substantially lower.

#### Business Interpretation

The results indicate an association between longer loan terms and higher charge-off rates within the selected sample. Loans with a 60-month repayment period show considerably higher observed credit risk than loans with a 36-month repayment period. However, this analysis establishes an association rather than causation, as other borrower and loan characteristics may also influence charge-off outcomes.


## 7.3 Repayment Analysis

### Q7. Principal and Interest Collection

**Business Question:** How much principal and interest has LendingClub collected from borrowers?

#### Results

| Metric                                  | Amount (USD)      |
|---                                      |---:               |
| Total Principal Received                | $951,369,015.15   |
| Total Interest Collection               | $243,355,218.52   |
| Total Late Fees                         | $155,545.17       |
| Total Payments Received                 | $1,209,400,042.72 |
| Total Funded Amount                     | $1,508,815,225.00 |
| Interest Contribution to Total Payments | 20.12%            |
| Principal Recovery Percentage           | 63.05%            |

**Note:** All financial figures represent the selected 100,000-loan sample, not LendingClub's complete lending portfolio.

#### Key Findings

- The sample recorded approximately $951.37 million in principal repayments and $243.36 million in interest collections.
- Interest contributed approximately 20.12% of total payments received.
- Principal repayments represented 63.05% of the total funded amount in the sample.

#### Business Interpretation

The results show that principal repayments form the largest component of borrower payments, while interest collections contribute a substantial share of total payments. The principal recovery percentage of 63.05% indicates that the principal received during the recorded period represents approximately 63.05% of the total amount funded in the sample. This is a cumulative repayment measure, not a final loan recovery rate, because some loans may still be active or outstanding.


### Q8. Recoveries from Charged-off Loans

**Business Question:** How much money has LendingClub recovered from charged-off loans?

#### Results

| Metric                         | Amount         |
|---                             |---:            |
| Number of Charged-off Loans    | 11,853         |
| Total Recoveries (USD)         | $14,492,294.10 |
| Collection Recovery Fees (USD) | $2,402,380.21  |
| Net Recoveries (USD)           | $12,089,913.89 |

**Note:** These figures represent recoveries from regular `Charged Off` loans in the selected 100,000-loan sample. The credit-policy-exception charged-off status is not included in this query.

#### Key Findings

- The sample recorded approximately $14.49 million in gross recoveries from 11,853 charged-off loans.
- Collection recovery fees amounted to approximately $2.40 million.
- After deducting collection recovery fees, net recoveries were approximately $12.09 million.

#### Business Interpretation

The results indicate that LendingClub recorded recoveries from loans that had been charged off. However, collection recovery fees reduced the amount retained from these recoveries. The net recovery figure represents gross recoveries less collection recovery fees; it should not be interpreted as the total amount of principal recovered or the overall recovery rate on charged-off loans.


## 7.4 Advanced Analysis

### Q9. Outstanding Principal by Loan Grade

**Business Question:** Which loan grades have the highest outstanding principal?

#### Results

| Loan Grade | Loans with Outstanding Balance | Outstanding Principal (USD) | Share of Outstanding Principal (%) |
|---         |---:                            |---:                         |---:                                |
| C          | 11,779                         | $127,603,838.10             | 30.01                              |
| B          | 11,880                         | $120,033,411.77             | 28.23                              |
| A          | 8,766                          | $90,617,745.14              | 21.31                              |
| D          | 5,351                          | $60,281,816.91              | 14.18                              |
| E          | 1,786                          | $19,599,707.60              | 4.61                               |
| F          | 400                            | $5,198,233.04               | 1.22                               |
| G          | 129                            | $1,831,064.12               | 0.43                               |

**Total Outstanding Principal:** $425,156,816.68

**Note:** All figures represent the selected 100,000-loan sample, not LendingClub's complete outstanding loan portfolio. Loan counts include only loans with a positive outstanding principal balance.

#### Key Findings

- Grade C has the highest outstanding principal at approximately $127.60 million, representing 30.01% of the sample's total outstanding principal.
- Grades B and C together account for approximately 58.24% of total outstanding principal.
- Grade G has the lowest outstanding principal at approximately $1.83 million, representing 0.43%.

#### Business Interpretation

The distribution indicates that outstanding principal is concentrated in Grades B and C within the selected sample. These grades therefore represent a substantial share of the portfolio's remaining principal exposure. Monitoring outstanding balances across loan grades can help identify where the portfolio's remaining credit exposure is concentrated.


### Q10. Loan Vintage Analysis

**Business Question:** How does loan performance vary across issue years?

#### Results

| Issue Year | Total Loans | Fully Paid | Charged Off | Charge-off Rate (%) | Fully Paid Rate (%) |
|---         |---:         |---:        |---:         |---:                 |---:                 |
| 2007       | 27          | 9          | 2           | 18.18               | 81.82               |
| 2008       | 109         | 61         | 10          | 14.08               | 85.92               |
| 2009       | 240         | 194        | 21          | 9.77                | 90.23               |
| 2010       | 569         | 463        | 60          | 11.47               | 88.53               |
| 2011       | 988         | 847        | 141         | 14.27               | 85.73               |
| 2012       | 2,426       | 2,010      | 416         | 17.15               | 82.85               |
| 2013       | 6,128       | 5,174      | 952         | 15.54               | 84.46               |
| 2014       | 10,710      | 8,188      | 1,915       | 18.95               | 81.05               |
| 2015       | 19,141      | 13,684     | 3,477       | 20.26               | 79.74               |
| 2016       | 16,987      | 9,173      | 2,742       | 23.01               | 76.99               |
| 2017       | 20,163      | 5,753      | 1,741       | 23.23               | 76.77               |
| 2018       | 22,512      | 2,182      | 376         | 14.70               | 85.30               |

**Note:** Charge-off and fully paid rates are calculated using only loans classified as either Charged Off or Fully Paid, including the corresponding credit-policy-exception statuses. Results represent the selected 100,000-loan sample.

#### Key Findings

- The 2017 vintage recorded the highest charge-off rate at 23.23%, followed closely by 2016 at 23.01%.
- The 2009 vintage recorded the lowest charge-off rate at 9.77%.
- Charge-off rates generally increased between 2012 and 2017, before declining to 14.70% in 2018.

#### Business Interpretation

The analysis shows variations in loan performance across different issue-year cohorts. The increase in charge-off rates between 2012 and 2017 suggests differences in credit performance across these vintages. However, newer loan vintages may not have had sufficient time to reach their final repayment outcomes. Therefore, their charge-off rates should not be directly compared with older, more mature vintages.


## 8. Key Insights and Findings

The analysis of the 100,000-loan sample produced the following key findings:

1. **Loan Portfolio Growth:** The sampled loan portfolio expanded substantially between 2007 and 2018, with 2018 recording the highest annual funded amount of approximately $359.04 million.

2. **Funding Growth:** Annual funding growth was particularly high during the earlier years. However, the sample recorded a 13.32% decline in funding in 2016 before recovering in subsequent years.

3. **Funding by Grade:** Grades C and B received the highest total funding, accounting for approximately 56.1% of the total funded amount in the sample.

4. **Credit Risk by Grade:** Grade F recorded the highest charge-off rate at 47.33%, compared with 6.15% for Grade A.

5. **Credit Risk by Loan Purpose:** Small business loans recorded the highest charge-off rate at 30.72% among the analysed loan purposes.

6. **Loan Term and Credit Risk:** The charge-off rate for 60-month loans was 32.26%, approximately 2.03 times the rate for 36-month loans.

7. **Repayment and Recovery:** Principal repayments accounted for approximately $951.37 million, while gross recoveries from regular charged-off loans amounted to approximately $14.49 million.

8. **Outstanding Principal:** Grades B and C together represented approximately 58.24% of the sample's total outstanding principal.

9. **Loan Vintage Performance:** The 2017 loan vintage recorded the highest observed charge-off rate at 23.23%. Newer vintages require cautious interpretation because many loans have not reached final repayment outcomes.


## 9. Limitations

The project has the following limitations:

1. **Sample Size:** The analysis uses 100,000 records rather than the complete LendingClub accepted-loan dataset.

2. **Sampling Method:** Systematic sampling was performed by selecting every 22nd row. This method may introduce selection bias if patterns exist in the original dataset's row ordering.

3. **Historical Data:** The dataset covers 2007–2018 Q4 and does not represent current lending market conditions.

4. **Loan Outcome Classification:** Charge-off rate calculations use only loans classified as Fully Paid or Charged Off, including their corresponding credit-policy-exception statuses. Loans with other statuses are excluded from these rate denominators.

5. **Loan Vintage Maturity:** Newer loan vintages may not have had sufficient time to reach final repayment outcomes, making direct comparisons with older vintages potentially misleading.

6. **Limited Borrower Information:** The selected dataset does not include every original dataset column. For example, annual income was not retained, limiting income-based borrower analysis.

7. **Association vs. Causation:** The analysis identifies relationships between loan characteristics and charge-off rates but does not establish causal relationships.


## 10. Conclusion

This project applied SQL to analyse LendingClub historical accepted-loan data and investigate loan portfolio composition, funding trends, credit risk, repayment activity and outstanding principal.

Using PostgreSQL, the analysis applied aggregation functions, conditional logic, Common Table Expressions (CTEs), window functions and date-based calculations to answer ten practical business questions.

The findings highlight differences in funding distribution across loan grades, variations in charge-off rates across loan characteristics and the concentration of outstanding principal within particular loan grades.

The project strengthened practical skills in SQL-based data analysis, financial data interpretation and translating query results into meaningful business insights.

Overall, it demonstrates how relational databases and SQL can be used to explore financial datasets and support data-driven portfolio analysis.