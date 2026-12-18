
# E-Commerce Order Cancellations and Fulfilment Efficiency Analysis
## Data Understanding and Dataset Relevance Assessment

## 1. Assessment Purpose

The purpose of this assessment is to establish an understanding of the available datasets, evaluate their analytical relevance, identify preliminary data quality considerations and determine the feasibility of addressing business questions BQ01-BQ05.

The original datasets remain unchanged during this phase.

## 2. Dataset Inventory

| Dataset | Records | Columns | Proposed Role |
| --- | ---: | ---: | --- |
| Amazon Sale Report.csv | 128,975 | 24 | Primary analytical dataset |
| Cloud Warehouse Compersion Chart.csv | 50 | 4 | Supplementary operational context |
| Expense IIGF.csv | 17 | 5 | Supplementary financial context |
| International sale Report.csv | 37,432 | 10 | Supplementary international sales context |
| May-2022.csv | 1,330 | 17 | Conditional product pricing context |
| P L March 2021.csv | 1,330 | 18 | Historical product pricing context |
| Sale Report.csv | 9,271 | 7 | Conditional product and inventory context |

## 3. Primary Dataset Assessment

| Assessment Component | Finding |
| --- | --- |
| Primary dataset | Amazon Sale Report.csv |
| Total records | 128,975 |
| Total columns | 24 |
| Distinct order identifiers | 120,378 |
| Orders containing multiple records | 6,846 |
| Additional repeated order identifier occurrences | 8,597 |
| Missing order identifiers | 0 |
| Orders containing multiple distinct statuses | 0 |
| Earliest recorded order date | 31 March 2022 |
| Latest recorded order date | 29 June 2022 |
| Invalid or missing parsed dates | 0 |
| Distinct order statuses | 13 |
| Fulfilment methods | Amazon and Merchant |
| Shipping service levels | Expedited and Standard |
| Distinct product categories | 9 |
| Distinct product sizes | 11 |
| Distinct non-missing geographical state labels | 69 |
| Recorded non-missing currency | INR |

## 4. Data Granularity

The primary dataset contains multiple records associated with individual order identifiers.

Consequently, individual dataset rows cannot automatically be treated as distinct customer orders.

| Analytical Level | Intended Application |
| --- | --- |
| Order level | Overall operational performance and distinct order metrics. |
| Order-line level | Product, size and segment-level analysis, subject to granularity validation. |
| Product-unit level | Recorded product quantities and affected units. |
| Segment level | Comparative operational performance across business dimensions. |
| Temporal level | Analysis of historical operational trends. |

Repeated order identifiers will not automatically be removed as duplicate records.

## 5. Reporting Period

The primary dataset covers recorded order dates from 31 March 2022 to 29 June 2022.

March and June represent incomplete calendar months within the observed reporting period.

Monthly order volumes will therefore be interpreted with consideration of reporting-period coverage.

The analysis represents historical operational performance and cannot automatically be generalised to current business conditions.

## 6. Business Question Feasibility

| ID | Analytical Requirement | Preliminary Feasibility | Supporting Evidence and Limitations |
| --- | --- | --- | --- |
| BQ01 | Cancellation, return and unsuccessful outcome analysis | Feasible with classification rules | Thirteen recorded order statuses are available. Final outcome and eligibility definitions require validation. |
| BQ02 | Recorded financial exposure associated with cancellations | Partially feasible | Monetary amounts and currency information are available, but a substantial proportion of cancelled records have missing monetary values. |
| BQ03 | Amazon versus merchant fulfilment comparison | Feasible | Both fulfilment methods are present. Comparable outcome definitions must be established. |
| BQ04 | Product category, size and geographical cancellation analysis | Feasible | Relevant segmentation fields are available. Small segment sizes and geographical inconsistencies require investigation. |
| BQ05 | Shipping service-level comparison | Feasible using status-based indicators | Expedited and Standard service levels are available. Actual delivery duration cannot be calculated from the identified fields. |

## 7. Preliminary Financial Data Assessment

| Assessment Component | Finding |
| --- | ---: |
| Cancelled records | 18,332 |
| Cancelled records with known monetary amounts | 10,766 |
| Cancelled records with missing monetary amounts | 7,566 |
| Monetary data coverage for cancelled records | 58.73% |
| Missing monetary data percentage for cancelled records | 41.27% |

Recorded financial exposure calculations will be limited to available and validated monetary values.

Missing monetary values will not automatically be replaced with zero.

Recorded cancelled-order values will not be interpreted as confirmed financial losses or recoverable revenue.

## 8. Preliminary Data Quality Considerations

| Data Quality Issue | Potential Impact | Required Investigation |
| --- | --- | --- |
| Repeated order identifiers | Inflated order counts if rows are treated as distinct orders. | Validate data granularity and aggregation rules. |
| Source index columns | May prevent detection of otherwise identical records. | Investigate duplicate records using relevant business fields. |
| Inconsistent column naming | May cause technical errors during data manipulation. | Standardise column names during data preparation. |
| Missing monetary values | Incomplete financial exposure calculations. | Assess monetary completeness and missing-value patterns. |
| Missing geographical information | Reduced geographical analytical coverage. | Evaluate completeness and appropriate missing-value treatments. |
| Potential geographical naming inconsistencies | Fragmented or inaccurate regional analysis. | Standardise and validate geographical labels. |
| Ambiguous order statuses | Inaccurate outcome classifications. | Establish a documented order outcome classification framework. |
| Incomplete reporting months | Misleading monthly volume comparisons. | Account for temporal coverage. |
| Small product segments | Unstable segment-level cancellation rates. | Evaluate observation volumes and appropriate sample thresholds. |
| Missing delivery timestamps | Inability to calculate actual fulfilment duration. | Use validated status-based operational indicators. |
| Unidentified source fields | Uncertain analytical relevance. | Investigate field contents before inclusion or exclusion. |

## 9. Supporting Dataset Relationship Assessment

Potential SKU relationships were investigated between the primary dataset and relevant supporting datasets.

| Supporting Dataset | Potential Join Field | Matching SKUs | Primary SKU Coverage | Join Key Unique |
| --- | --- | ---: | ---: | --- |
| Sale Report | SKU Code | [Insert result] | [Insert result] | [Insert result] |
| May-2022 | Sku | [Insert result] | [Insert result] | [Insert result] |
| P L March 2021 | Sku | [Insert result] | [Insert result] | [Insert result] |
| International sale Report | SKU | [Insert result] | [Insert result] | [Insert result] |

Matching product identifiers do not independently establish that datasets can be joined reliably.

Reporting-period compatibility, join cardinality, product identifier consistency and business relevance must also be validated.

## 10. Dataset Inclusion Decisions

| Dataset | Decision | Justification |
| --- | --- | --- |
| Amazon Sale Report | Include | Contains the core fields required for BQ01-BQ05. |
| Sale Report | Conditional | Potential product and inventory context, subject to relationship and temporal validation. |
| May-2022 | Conditional | Potential supplementary pricing information, subject to relationship and price applicability validation. |
| P L March 2021 | Exclude from core analysis | Apparent historical pricing period differs from the primary order reporting period. |
| International sale Report | Exclude from core analysis | Does not directly provide the required cancellation and fulfilment outcome information. |
| Cloud Warehouse Compersion Chart | Exclude from core analysis | No reliable order-level relationship has been established. |
| Expense IIGF | Exclude from core analysis | No reliable order-level financial relationship has been established. |

## 11. Assessment Conclusion

The Amazon Sale Report is suitable as the primary dataset for the E-Commerce Order Cancellations and Fulfilment Efficiency Analysis project.

The available fields support investigation of all five primary business questions, subject to documented outcome definitions, data quality treatments and analytical limitations.

The most significant preliminary considerations include repeated order identifiers, incomplete monetary information, ambiguous order outcomes, incomplete reporting months and differences in segment observation volumes.

The next phase will establish a comprehensive data dictionary and conduct a detailed data quality assessment before preparing the analysis-ready datasets.

No original source records have been modified, removed or joined during the data understanding phase.
