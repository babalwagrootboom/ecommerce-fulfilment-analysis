# Analytical Methodology

## E-Commerce Order Cancellations and Fulfilment Efficiency Analysis

## 1. Methodology Overview

This project applies a structured, reproducible data analytics methodology to investigate e-commerce order cancellations, fulfilment performance, operational risk and recorded cancellation-related financial exposure.

The methodology integrates descriptive, diagnostic, exploratory statistical and prescriptive analytical techniques to identify operational patterns and support evidence-based business recommendations.

## 2. Analytical Objectives

The primary analytical objectives are to:

- Quantify the prevalence and distribution of order cancellations.
- Evaluate cancellation performance across fulfilment methods and shipping service levels.
- Identify product categories and SKUs associated with elevated cancellation risk.
- Assess geographical variations in cancellation performance.
- Evaluate temporal cancellation patterns.
- Quantify recorded cancellation-related monetary amounts.
- Identify operational improvement opportunities.

## 3. Analytical Data Sources

The primary source dataset is the Amazon Sale Report dataset.

Two cleaned analytical datasets were developed during the data preparation stage.

| Dataset | Granularity | Analytical Purpose |
| --- | --- | --- |
| cleaned_order_lines.csv | Individual source transaction record | Product, geographical, operational and financial analysis |
| cleaned_orders.csv | Distinct order identifier | Order volumes, full and partial cancellations, and order-level performance |

The original source dataset is preserved to maintain reproducibility and traceability.

## 4. Analytical Granularity

Order-level and source-record-level analyses are conducted separately.

The order-level dataset contains one observation per distinct order identifier. This prevents legitimate multi-record orders from inflating order counts.

The source-record-level dataset preserves individual transaction records and supports product, geographical, operational and financial segmentation.

Metrics calculated at different levels of granularity are not used interchangeably.

## 5. Operational Outcome Classification

Original order statuses were consolidated into the following analytical classifications:

| Classification | Description |
| --- | --- |
| Cancelled | Source record explicitly labelled cancelled |
| Confirmed delivered | Explicit delivery-to-buyer confirmation |
| Delivery unconfirmed | Shipped status without explicit final delivery confirmation |
| Returned to seller | Recorded return-to-seller outcome |
| Return in progress | Return-to-seller process underway |
| Unsuccessful fulfilment | Damaged, lost-in-transit or rejected-by-buyer status |
| In progress | Shipping, picked-up or out-for-delivery status |
| Pending | Pending or awaiting collection |
| Unknown | Missing or unmapped operational classification, if present |

Original operational statuses are retained for traceability.

Potentially inconsistent order and courier status combinations are flagged rather than automatically corrected.

## 6. Order-Level Cancellation Classification

| Classification | Definition |
| --- | --- |
| Fully cancelled | Every source record associated with an order is labelled cancelled |
| Partially cancelled | At least one, but not every, source record is labelled cancelled |
| Not currently cancelled | No associated source records are labelled cancelled |
| Unknown | At least one associated cancellation indicator cannot be classified |

These classifications represent observed operational statuses within the available dataset rather than confirmed final lifetime outcomes.

## 7. Key Performance Indicators

Performance indicators are organised into six analytical categories:

1. Order cancellation performance.
2. Fulfilment performance.
3. Product performance.
4. Geographical performance.
5. Temporal performance.
6. Financial exposure.

### Business Question Alignment

All analytical metrics are aligned with the five primary
business questions defined in the business requirements.

Financial exposure is addressed under BQ02, fulfilment
performance under BQ03, product category, size and
geographical performance under BQ04, and shipping service
performance under BQ05.

The exploratory data analysis stage supplements the
existing KPI framework with distinct-order operational
outcome indicators and product-size performance indicators.

### 7.1 Primary Cancellation Metrics

| KPI | Calculation |
| --- | --- |
| Full order cancellation rate | Fully cancelled orders / eligible distinct orders × 100 |
| Partial order cancellation rate | Partially cancelled orders / eligible distinct orders × 100 |
| Any order cancellation rate | Fully and partially cancelled orders / eligible distinct orders × 100 |
| Source-record cancellation rate | Cancelled source records / eligible source records × 100 |
| Classification coverage | Eligible observations / total observations × 100 |

### 7.2 Segment Performance Metrics

| KPI | Calculation |
| --- | --- |
| Segment cancellation rate | Cancelled segment records / eligible segment records × 100 |
| Cancellation contribution | Cancelled segment records / total cancelled source records × 100 |
| Relative cancellation risk | Segment cancellation rate / overall source-record cancellation rate |

### 7.3 Financial Performance Metrics

| KPI | Calculation |
| --- | --- |
| Recorded cancelled amount | Sum of eligible recorded amounts on cancelled source records, by currency |
| Monetary information coverage | Cancelled records with available amounts / total cancelled records × 100 |
| Financial eligibility coverage | Financially eligible cancelled records / total cancelled records × 100 |
| Average recorded cancelled amount | Recorded eligible cancelled amount / financially eligible cancelled records in the same currency |

Detailed metric definitions, calculation rules, eligibility requirements and interpretation limitations are documented in `kpi_dictionary.csv`.

## 8. Analytical Eligibility Requirements

Unknown cancellation classifications are excluded from the corresponding cancellation rate denominators.

All retained records remain available for analyses for which they are eligible.

Missing geographical information is represented through separate analytical classifications. Unknown geographical segments are retained for overall reconciliation but excluded from named-region risk rankings.

Financial calculations require usable monetary amounts and currency information.

Undefined rates are represented as missing values rather than zero when an eligible denominator does not exist.

## 9. Analytical Techniques

### 9.1 Descriptive Analysis

Descriptive analysis will summarise transaction volumes, cancellation counts, cancellation rates, operational outcomes, geographical distributions and recorded monetary amounts.

Frequency distributions, summary statistics and grouped aggregations will be used to establish baseline performance.

### 9.2 Diagnostic Analysis

Diagnostic analysis will investigate associations between cancellations and operational characteristics, including:

- Fulfilment method.
- Shipping service level.
- Product category.
- SKU.
- Shipping state.
- Reporting period.

Cross-tabulation and segmented comparisons will be used to identify meaningful operational patterns.

Observed relationships will not automatically be interpreted as causal effects.

### 9.3 Exploratory Statistical Analysis

Subject to analytical eligibility and statistical assumptions, exploratory statistical techniques may include:

- Chi-square tests of independence.
- Cramér's V effect size.
- Cancellation rate confidence intervals.
- Pareto analysis.
- Threshold sensitivity analysis.

Statistical significance will be interpreted alongside effect size, transaction volume, reporting limitations and business relevance.

### 9.4 Prescriptive Analysis

Prescriptive analysis will translate validated findings into actionable operational recommendations.

Recommendations will consider potential business impact, implementation feasibility, investigation priority and measurable performance indicators.

Illustrative improvement scenarios will be distinguished from predictive forecasts.

## 10. Temporal Analysis

The source reporting period extends from 31 March 2022 to 29 June 2022.

| Reporting Month | Observed Days | Calendar Days | Observed Coverage |
| --- | ---: | ---: | ---: |
| March 2022 | 1 | 31 | 3.23% |
| April 2022 | 30 | 30 | 100.00% |
| May 2022 | 31 | 31 | 100.00% |
| June 2022 | 29 | 30 | 96.67% |

Incomplete reporting periods are retained and explicitly identified.

Direct month-on-month volume comparisons are restricted to consecutive months with complete observed calendar coverage.

Average daily transaction volumes are calculated using observed reporting days as supplementary measures.

Complete observed calendar coverage does not independently establish that every transaction was captured.

## 11. Segment Risk Prioritisation

Segment prioritisation considers both observed cancellation rate and absolute cancellation volume.

A provisional minimum of 30 eligible source records is applied to comparative segment rankings.

The overall source-record cancellation rate serves as an internal descriptive benchmark.

The median cancellation count among eligible peer segments serves as the cancellation volume threshold.

| Classification | Criteria |
| --- | --- |
| Prioritise | Above-benchmark cancellation rate and high cancellation volume |
| Investigate | Above-benchmark cancellation rate and low cancellation volume |
| Optimise | At-or-below-benchmark cancellation rate and high cancellation volume |
| Monitor | At-or-below-benchmark cancellation rate and low cancellation volume |

These thresholds represent exploratory analytical conventions rather than approved organisational performance targets.

Low-volume segments are retained and threshold sensitivity will be considered during subsequent analysis.

## 12. Financial Analysis Methodology

Financial analysis is restricted to records containing usable monetary amounts and currency information.

Missing monetary amounts are not imputed.

Recorded cancelled amounts are aggregated separately by currency.

Monetary information coverage and financial eligibility coverage are reported alongside financial exposure indicators.

Differences in financial information coverage across fulfilment methods may introduce reporting bias.

Recorded monetary amounts associated with cancellations are not automatically interpreted as confirmed lost revenue, lost profit or total economic loss.

## 13. Fulfilment Performance Limitations

Operational status reporting practices differ across fulfilment methods.

Amazon-fulfilled records predominantly use a generic shipped classification, while merchant-fulfilled records provide more detailed delivery and return-related classifications.

Consequently, confirmed-delivery and return-related record shares are descriptive reporting indicators rather than directly comparable final fulfilment success measures.

Delivery processing duration, average delivery time and on-time delivery performance are outside the analytical scope because the required timestamps are unavailable.

## 14. Data Quality Considerations

The methodology incorporates the following data quality limitations:

- Missing monetary and currency information.
- Missing courier statuses.
- Potential business-level duplicate records.
- Legitimate repeated order identifiers.
- Inconsistent geographical representations.
- Potential numerical outliers.
- Incomplete reporting periods.
- Ambiguous operational outcomes.
- Potential order and courier status conflicts.

Potential anomalies are retained and flagged unless sufficient evidence establishes that they are erroneous.

Detailed cleaning decisions are documented in `data_cleaning_log.md`.

## 15. KPI Validation

Performance indicators are validated through:

- Order-level classification reconciliation.
- Source-record cancellation count reconciliation.
- Grouped transaction and cancellation volume reconciliation.
- Percentage range validation.
- Financial eligibility reconciliation.
- Financial aggregation checks by currency.
- Temporal reporting eligibility checks.
- Subsequent Python and SQL result comparisons.

Primary KPI validation results:

| Validation Attribute | Result |
| --- | --- |
| Primary validation checks passed | 20 |
| Total primary validation checks | 20 |
| Percentage range validation | Passed — all assessed non-missing percentage values fell within the expected range of 0% to 100%, with no out-of-range values detected. |
| Financial reconciliation by currency | Financial totals reconcile by currency. |
| Export verification | All KPI exports verified. |

Detailed validation results are available in `kpi_validation.csv` and `kpi_percentage_validation.csv`.

## 16. Analytical Tools

| Tool | Purpose |
| --- | --- |
| Python | Data processing and analytical calculations |
| Pandas | Data manipulation and grouped performance metrics |
| NumPy | Numerical calculations and analytical conditions |
| Jupyter Notebook | Reproducible analytical workflows |
| SQLite | SQL analysis and metric validation |
| Matplotlib and Seaborn | Exploratory visualisation |
| SciPy and Statsmodels | Subsequent statistical investigation |
| Plotly and Streamlit | Subsequent interactive dashboard development |
| Git and GitHub | Version control and portfolio documentation |

## 17. Reproducibility

The analytical workflow is documented through sequential Jupyter notebooks, structured documentation and exported analytical summaries.

The KPI development notebook, `04_kpi_development.ipynb`, establishes the baseline performance indicators and reusable calculation functions.

Subsequent analytical stages will apply the documented metric definitions consistently.

## 18. Business Interpretation and Recommendation Development

Validated descriptive, SQL and statistical findings were
translated into business recommendations.

Recommendation priorities were established using cancellation
rates, absolute cancellation volumes, statistical evidence,
recorded monetary exposure and data quality considerations.

A proposed implementation roadmap and performance measurement
framework were developed to support operational investigation
and continuous monitoring.

Recommendations were treated as hypotheses for business
evaluation rather than established causal interventions.

Detailed findings and recommendations are documented in:

- `reports/executive_summary.md`
- `reports/business_recommendations.md`

## 19. Methodological Conclusion

The analytical methodology establishes a consistent framework for evaluating e-commerce order cancellations and fulfilment performance.

The framework distinguishes analytical granularity, accounts for data quality limitations, establishes appropriate performance denominators and supports reproducible metric calculations.

The resulting performance indicators provide the foundation for exploratory analysis, statistical investigation, operational recommendations and interactive dashboard development.