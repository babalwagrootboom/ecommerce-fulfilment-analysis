# SQL Business Analysis Findings

## 1. Assessment Information

| Attribute | Description |
| --- | --- |
| Project | E-Commerce Order Cancellations and Fulfilment Efficiency Analysis |
| Analysis stage | SQL database development and business analysis |
| Database platform | SQLite |
| Analytical notebook | 06_sql_business_analysis.ipynb |
| Distinct orders | 120,378 |
| Source records | 128,975 |
| Reporting period | 31 March 2022 – 29 June 2022 |

## 2. SQL Business Question Findings

| ID | Principal SQL Finding | Analytical Granularity |
| --- | --- | --- |
| BQ01 | 14.28% of orders were fully cancelled, 1.54% had recorded return-to-seller outcomes and 15.83% had at least one recorded unsuccessful outcome. | Distinct order |
| BQ02 | Recorded cancelled monetary value amounted to INR 6,919,284.30, with 58.73% financial eligibility coverage. | Cancelled source record |
| BQ03 | Merchant fulfilment recorded a 17.54% cancellation rate compared with 12.86% for Amazon fulfilment. Recorded return-to-seller shares were 5.09% and 0.00%, respectively. | Distinct order |
| BQ04 | Set and kurta products, XS, S and M sizes, and regional classifications including Himachal Pradesh, Mizoram and Kerala exhibited elevated cancellation rates. | Source record |
| BQ05 | Standard shipping recorded a 17.16% order cancellation rate and 22.15% recorded unsuccessful outcome share, compared with 12.97% for both indicators in expedited shipping. | Distinct order |

## 3. Advanced SQL Findings

| Analytical Investigation | Principal Finding |
| --- | --- |
| Fulfilment-service interaction | Within Amazon fulfilment, standard shipping exhibited a lower source-record cancellation rate than expedited shipping. No merchant-expedited observations were available. |
| Product category-size interaction | Set and kurta combinations represented significant cancellation volumes, with elevated cancellation rates among XS sizes. |
| Regional fulfilment interaction | Merchant fulfilment exhibited higher cancellation rates in 30 of 32 comparable regional classifications. |
| Regional benchmark-gap analysis | [Insert findings from Cell 44]. |
| SKU Pareto analysis | 1,808 SKUs, representing 25.13% of observed SKUs, accounted for at least 80% of cancellations. |
| Monthly performance | April-to-May order volume decreased by 14.47%, while the full cancellation rate decreased by 0.68 percentage points. |

## 4. SQL Techniques Applied

| SQL Technique | Project Application |
| --- | --- |
| CREATE TABLE | Relational database schema development |
| PRIMARY KEY and FOREIGN KEY | Database integrity and relational design |
| INNER JOIN | Order-level operational outcome views |
| LEFT JOIN | Financial and multidimensional performance comparisons |
| CROSS JOIN | Complete fulfilment-service combinations and comparative metrics |
| GROUP BY | Segment-level KPI calculation |
| HAVING | Minimum-volume eligibility requirements |
| CASE WHEN | Conditional operational classification |
| Common table expressions | Multi-stage analytical calculations |
| UNION ALL | Consolidated analytical outputs |
| DENSE_RANK | Comparative cancellation risk rankings |
| ROW_NUMBER | SKU ranking |
| SUM OVER | Cumulative Pareto calculations |
| LAG | Month-on-month performance comparisons |

## 5. Validation Summary

| Validation Stage | Expected Checks | Checks Passed |
| --- | ---: | ---: |
| Pre-import validation | 8 | 8 |
| Database integrity validation | 13 | 13 |
| SQL view validation | 4 | 4 |
| SQL and Python reconciliation | 14 | 14 |

## 6. Analytical Limitations

- Operational status reporting differs between fulfilment methods.
- Recorded returns to seller do not necessarily represent conventional customer returns.
- Monetary values are affected by incomplete financial information coverage.
- Recorded cancelled values are not confirmed financial losses.
- Incomplete reporting months limit temporal comparisons.
- Benchmark-gap analysis is descriptive and not a causal estimate of preventable cancellations.
- SQL and Python agreement establishes calculation consistency, not causal validity.

## 7. Conclusion

The SQL stage extended the reproducibility of the analytical
project by establishing a relational database and structured
SQL analytical queries.

The SQL results supported the operational patterns identified
during the exploratory data analysis stage.

The analytical findings provide a foundation for subsequent
statistical testing, dashboard development and evidence-based
business recommendations.