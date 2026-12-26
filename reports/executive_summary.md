# Executive Summary

## E-Commerce Order Cancellations and Fulfilment Efficiency Analysis

## 1. Business Context

E-commerce order cancellations and unsuccessful fulfilment
outcomes can adversely affect operational efficiency,
customer experience and recorded commercial performance.

This project investigates cancellation patterns within
historical Amazon marketplace transaction data to identify
operational segments requiring further investigation and
opportunities to improve performance measurement.

## 2. Analytical Objectives

The analysis aimed to:

- Establish operational cancellation and unsuccessful
  fulfilment benchmarks.
- Compare fulfilment methods and shipping service levels.
- Identify elevated cancellation rates across products,
  sizes, SKUs and geographical classifications.
- Quantify recorded cancellation-related monetary exposure.
- Evaluate statistical evidence supporting the observed
  operational associations.
- Develop evidence-based business recommendations.

## 3. Analytical Scope and Methodology

The analytical population comprised 128,975 source
transaction records representing 120,378 distinct orders
across the observed reporting period from March to June 2022.

April and May were the complete observed reporting months.

The project incorporated:

- Data quality assessment and systematic cleaning.
- Business KPI development and validation.
- Exploratory data analysis using Python.
- SQL-based analytical reconciliation.
- Statistical hypothesis testing with Holm correction.
- Order-clustered and adjusted logistic regression.
- Sensitivity analysis.
- Interactive dashboard development using Streamlit
  and Plotly.

Distinct-order and source-record calculations were maintained
separately to preserve appropriate analytical granularity.

## 4. Principal Performance Indicators

| Performance Indicator | Result |
| --- | --- |
| Distinct orders | 120,378 |
| Source transaction records | 128,975 |
| Fully cancelled orders | 17,185 |
| Full order cancellation rate | 14.28% |
| Cancelled source records | 18,332 |
| Source-record cancellation rate | 14.21% |
| Orders with recorded unsuccessful outcomes | 15.83% |
| Recorded cancelled monetary amount | INR 6,919,284.30 |
| Financial eligibility coverage | 58.73% |
| Merchant order cancellation rate | 17.54% |
| Amazon order cancellation rate | 12.86% |
| Statistically supported associations | 8 of 8 |

## 5. Principal Analytical Findings

### 5.1 Fulfilment Performance

Merchant fulfilment exhibited a cancellation rate of 17.54%,
compared with 12.86% for Amazon fulfilment.

The difference of 4.68 percentage points corresponded to
a relative cancellation risk of 1.36 and remained statistically
significant following multiple-testing correction.

Sensitivity testing demonstrated that this association remained
stable across alternative data quality exclusion scenarios.

### 5.2 Shipping Service Performance

Standard shipping exhibited a higher aggregate cancellation
rate than expedited shipping.

However, within Amazon fulfilment, standard shipping recorded
a cancellation rate of 4.35%, compared with 12.97% for
expedited shipping.

Adjusted logistic regression indicated that Amazon expedited
and merchant standard shipping exhibited 3.24 and 4.61 times
the cancellation odds of Amazon standard shipping,
respectively.

These findings highlight the importance of evaluating
shipping service performance within comparable fulfilment
populations.

### 5.3 Product and SKU Performance

Set and kurta products accounted for 7,337 and 7,255
cancelled source records, respectively.

Together, these categories represented approximately 79.60%
of recorded cancellations.

Size XS exhibited the highest size-level cancellation rate
of 16.70%, while size M generated the greatest cancellation
volume of 3,375 source records.

SKU Pareto analysis identified 1,808 SKUs, representing
25.13% of all SKUs, accounting for at least 80% of
recorded cancellations.

### 5.4 Regional Performance

Cancellation rates differed across geographical classifications.

Kerala recorded a cancellation rate of 17.84% and
1,175 cancelled source records, making it a priority
for further operational investigation.

Maharashtra generated the highest cancellation volume
of 2,966 source records, despite recording a cancellation
rate below the overall source-record benchmark.

Regional priorities should therefore consider both cancellation
rates and absolute cancellation volumes.

### 5.5 Financial Exposure

The total recorded cancellation-related monetary amount
was INR 6,919,284.30.

However, only 58.73% of cancelled source records satisfied
the financial eligibility requirements.

Financial eligibility coverage varied substantially between
Amazon fulfilment (49.08%) and merchant fulfilment (74.86%).

Consequently, recorded monetary amounts should not be
interpreted as comprehensive financial losses, confirmed
lost revenue or lost profit.

### 5.6 Temporal Performance

Between April and May 2022, order volume decreased by
14.47%, while the full order cancellation rate decreased
by 0.68 percentage points.

The restricted reporting period limits the assessment of
long-term trends and seasonal performance.

## 6. Executive Conclusion

The analysis identified statistically supported operational
associations involving fulfilment methods, shipping service
levels, product categories, product sizes, geographical
classifications and financial information coverage.

Merchant fulfilment, high-volume product categories,
selected product sizes and regional classifications represent
important areas for targeted investigation.

The findings support improved operational monitoring,
more consistent financial and fulfilment reporting, and
structured investigation of cancellation-related risks.

However, the available data does not establish the causes
of individual cancellations or demonstrate that operational
interventions would necessarily reduce cancellation rates.

The recommendations should therefore be implemented through
controlled investigation, pilot initiatives and ongoing
performance measurement.
