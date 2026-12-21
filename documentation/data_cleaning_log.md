
# E-Commerce Order Cancellations and Fulfilment Efficiency Analysis
## Data Quality Assessment and Data Cleaning Log

## 1. Purpose

This document records the data quality issues identified within the primary analytical dataset, their potential business implications and proposed data preparation treatments.

The document establishes an auditable record of analytical decisions and will be updated as cleaning transformations are implemented and validated.

## 2. Assessment Information

| Attribute | Description |
| --- | --- |
| Primary dataset | Amazon Sale Report.csv |
| Assessment notebook | notebooks/02_data_quality_assessment.ipynb |
| Technical data dictionary | documentation/data_dictionary.csv |
| Business data dictionary | documentation/data_dictionary.md |
| Data quality profile | documentation/data_quality_profile.csv |
| Data quality issue register | documentation/data_quality_issues.csv |
| Current stage | Data quality assessment |
| Cleaning implementation status | Completed — data cleaning, transformation and post-cleaning validation implemented in 03_data_cleaning.ipynb. Outstanding data limitations documented. |
| Source data preservation | Original source dataset retained unchanged |

## 3. Baseline Data Quality Profile

| Metric | Baseline Value |
| --- | ---: |
| Source records | 128,975 |
| Original fields | 24 |
| Total data cells | 3,095,400 |
| Missing cells | 210,495 |
| Non-missing cells | 2,884,905 |
| Missing-value percentage | 6.80% |
| Completeness percentage | 93.20% |
| Exact duplicate rows | 0 |
| Distinct order identifiers | 120,378 |
| Potential duplicate records excluding source index | 0 |

Baseline figures will be reconciled against the cleaned analytical dataset during data preparation.

## 4. Data Quality Assessment Dimensions

| Dimension | Assessment Focus |
| --- | --- |
| Completeness | Missing values and financial data coverage |
| Uniqueness | Exact duplicates and potential business-level duplicates |
| Validity | Date formats, numerical values and postal identifier formats |
| Consistency | Categorical labels, geographical information and operational statuses |
| Accuracy | Plausibility of recorded values, subject to source verification limitations |
| Timeliness | Historical reporting coverage and incomplete reporting periods |

## 5. Data Quality Issue Register

| ID | Issue | Affected Records or Fields | Severity | Business Impact |
| --- | --- | --- | --- | --- |
| DQ01 | Missing monetary amounts | 7795 | High | Incomplete cancellation-related financial exposure |
| DQ02 | Potential business-level duplicates | 6 | High | Potential inflation of operational and financial metrics |
| DQ03 | Repeated order identifiers | 6846 | High | Risk of incorrect order-level calculations |
| DQ04 | Missing courier statuses | 6872 | Medium | Incomplete shipment outcome visibility |
| DQ05 | Invalid date representations | 0 | High if detected | Potential distortion of temporal analysis |
| DQ06 | Missing geographical information | 33 | Medium | Incomplete regional performance analysis |
| DQ07 | Potential monetary outliers | 3600 | Medium | Potential distortion of financial summaries |
| DQ08 | Inconsistent categorical labels | 2 affected fields: ship-city (8,955 original labels reduced to 7,297); ship-state (69 original labels reduced to 47, with 257 records containing surrounding whitespace) | Medium | Fragmented analytical classifications |
| DQ09 | Inconsistent geographical labels | 2 affected fields: ship-city (8,955 distinct labels reduced to 7,297) and ship-state (69 distinct labels reduced to 47). Additional spelling variations and alternative geographical names identified, including Rajasthan/Rajsthan and Odisha/Orissa | Medium | Fragmented regional performance metrics |
| DQ10 | Incomplete reporting periods | None | Medium | Misleading comparisons of monthly transaction volumes |
| DQ11 | Ambiguous operational outcomes | 220 potentially inconsistent order and courier status combinations identified. No cancelled records with a shipped courier status detected. Differences in operational status reporting granularity across fulfilment methods and shipping service levels were also identified. A general Shipped status does not establish confirmed delivery | High | Potential misclassification of order outcomes |
| DQ12 | Unidentified technical fields | 2 fields: index (128,975 unique values, no missing values, appears to be a source row identifier) and Unnamed: 22 (79,925 False values and 49,050 missing values, representing 38.03% missingness, with no confirmed business meaning) | Low | Unnecessary analytical complexity |
| DQ13 | Potentially malformed postal identifiers | 33 | Medium | Reduced reliability of detailed geographical segmentation |
| DQ14 | Zero or unusual quantities | Zero quantities: 12,807 ; negative quantities: 0 ; invalid quantities: 0 ; non-integer quantities: 0 | Medium | Potential misinterpretation of product-unit metrics |
| DQ15 | Inconsistent column naming conventions | 22 of 24 original fields contain inconsistent capitalisation, spaces, hyphens or special characters. Only currency and index comply with the snake_case naming convention | Low | Reduced technical consistency |

Issues with zero affected records will be marked as not detected rather than confirmed data defects.

Potential anomalies and repeated identifiers do not automatically represent erroneous data.

## 6. Data Cleaning Decisions and Implementation Status

| Issue ID | Proposed Treatment | Justification | Implementation Status |
| --- | --- | --- | --- |
| DQ01 | Preserved missing monetary amounts and created financial eligibility indicators. | Unsupported imputation could distort financial metrics. | Implemented |
| DQ02 | Investigated and flagged potential duplicate records without automatic removal. | Repeated business records may represent legitimate transactions. | Implemented — residual uncertainty retained |
| DQ03 | Created separate order-level and order-line-level datasets. | Multiple source records may legitimately belong to one order. | Implemented |
| DQ04 | Preserved missing courier information and created an unknown analytical classification. | Missing shipment information does not establish failed fulfilment. | Implemented |
| DQ05 | Converted dates to datetime and assessed invalid representations. | Temporal analysis requires valid date representations. | Implemented — subject to validation results |
| DQ06 | Preserved missing geographical information and created analytical indicators. | Records remain relevant to non-geographical analysis. | Implemented |
| DQ07 | Investigated and flagged potential monetary outliers using the IQR method. | Statistical outliers may represent legitimate transactions. | Implemented — outliers retained |
| DQ08 | Standardised categorical whitespace and capitalisation. | Consistent classifications improve analytical reliability. | Implemented |
| DQ09 | Standardised geographical labels and applied verified state-name mappings. | Consistent geographical labels improve regional aggregation. | Implemented — unverified variants retained |
| DQ10 | Created temporal features and reporting coverage indicators. | Incomplete reporting months may distort volume comparisons. | Implemented |
| DQ11 | Created operational outcome classifications and status conflict indicators. | Ambiguous operational outcomes require explicit classification. | Implemented — ambiguous outcomes retained |
| DQ12 | Preserved the source index and excluded the unidentified technical field. | Supports traceability while reducing unnecessary complexity. | Implemented |
| DQ13 | Preserved postal identifiers as text and validated their format. | Postal identifiers are not numerical measures. | Implemented — unresolved anomalies flagged |
| DQ14 | Investigated zero and invalid quantities and created quality indicators. | Unusual quantities may represent legitimate operational conditions. | Implemented — unusual values retained |
| DQ15 | Standardised column names using snake_case. | Improves compatibility across analytical tools. | Implemented |

## 7. Financial Data Quality Assessment

| Metric | Assessment Result |
| --- | ---: |
| Cancelled source records | 18,332 |
| Cancelled records with available monetary amounts | 10,766 |
| Cancelled records with missing monetary amounts | 7,566 |
| Monetary information coverage | 58.73% |
| Cancelled records with usable amount and currency | 10,766 |
| Financial eligibility percentage | 58.73% |

The available monetary information may not represent the full financial exposure associated with cancellations.

Recorded monetary amounts will not automatically be interpreted as confirmed revenue losses or lost profit.

Financial metrics will communicate relevant data coverage limitations.

## 8. Operational Data Quality Considerations

| Consideration | Analytical Implication |
| --- | --- |
| Different status reporting practices | May affect comparability across fulfilment methods. |
| Shipped status without confirmed delivery | Does not establish successful final delivery. |
| Return-to-seller classifications | Do not necessarily represent conventional post-delivery customer returns. |
| Multiple statuses within one order | Requires documented order-level aggregation rules. |
| Missing courier status | Does not automatically establish unsuccessful fulfilment. |
| Incomplete reporting months | Requires careful interpretation of temporal trends. |

## 9. Data Cleaning Principles

- Preserve the original source dataset.
- Investigate data quality issues before implementing treatments.
- Avoid unsupported missing-value imputation.
- Retain legitimate multi-product order records.
- Distinguish source records from distinct orders.
- Preserve business identifiers.
- Avoid automatic removal of statistical outliers.
- Document analytical eligibility requirements.
- Record the justification for each implemented transformation.
- Reconcile original and cleaned dataset dimensions.

## 10. Cleaning Implementation Log

Data cleaning transformations were implemented in
03_data_cleaning.ipynb.

Each transformation was documented with its associated
data quality issue, implementation method, affected
records or fields and validation outcome.

The detailed cleaning action register is available in
data_cleaning_actions.csv.

## 10. Cleaning Implementation Log

| Action ID | Related Issue | Transformation Implemented | Before | After | Records or Fields Affected | Validation Result |
| --- | --- | --- | --- | --- | ---: | --- |
| CL01 | DQ15 | Standardised column names to snake_case | 24 | 24 | 22 | Passed: unique column names |
| CL02 | DQ12 | Renamed source index and removed unidentified technical field | 24 | 23 | 2 | Passed: source identifiers preserved |
| CL03 | DQ02 | Flagged potential business-level duplicates | 6 | Retained for investigation | 12 | Passed: no unsupported record deletion |
| CL04 | DQ05 | Converted source dates to datetime | str | datetime64[us] | 128,975 | Invalid date representations: 0 |
| CL05 | DQ05 | Converted source dates to datetime | str | datetime64[us] | 128,975 | Invalid date representations: 0 |
| CL06 | DQ13 | Preserved postal codes as text and validated format | Original postal representation | Standardised text representation | 128,942 | Potentially malformed: 0 |
| CL07 | DQ08 | Standardised categorical whitespace and capitalisation | Original categorical representations | Consistent categorical representations | 9 | Review categorical cleaning summary |
| CL08 | DQ09 | Standardised geographical labels and verified state variants | Original geographical representations | Standardised geographical representations | 5 | Review geographical reconciliation summary |
| CL09 | DQ01 | Preserved missing monetary amounts | 7,795 | 7,795 | 7,795 | Missing monetary values retained |
| CL10 | DQ04 | Created unknown courier status classification | 6,872 | 0 | 6,872 | Original courier missingness preserved |
| CL11 | DQ06 | Created geographical missingness indicators and labels | Original missing geographical values | Unknown analytical classification | 33 | All geographical records retained |
| CL12 | DQ07 | Flagged potential monetary outliers using IQR | Unassessed monetary observations | Outlier indicators created | 3,600 | No automatic outlier removal |
| CL13 | DQ14 | Investigated zero and invalid quantities | Original quantity values | Quantity quality indicators created | 12,807 | Original quantities retained |
| CL14 | DQ11 | Created operational classifications and status conflict flags | 13 | 8 | 220 | Unmapped statuses: 0 |
| CL15 | DQ01 | Established financial eligibility indicators | 18,332 | 10,766 | 7,566 | Financial coverage explicitly calculated |
| CL16 | DQ10 | Created temporal features and reporting coverage indicators | Original date field | Derived temporal features | 128,975 | Incomplete reporting months identified |
| CL17 | DQ03 | Created separate order-line and order-level datasets | 128,975 | 120,378 | 6,846 | Order-level aggregation completed |

## 11. Post-Cleaning Reconciliation

## 11. Post-Cleaning Reconciliation

| Metric | Before Cleaning | After Cleaning | Difference | Explanation |
| --- | ---: | ---: | ---: | --- |
| Total source records | 128,975 | 128,975 | 0 | All source records retained. |
| Total fields | 24 | 72 | 48 | Technical field removal and analytical feature creation. |
| Distinct order identifiers | 120378 | 120378 | 0 | Legitimate multi-record orders preserved. |
| Missing monetary amounts | 7,795 | 7,795 | 0 | Missing amounts intentionally retained. |
| Missing original courier statuses | 6,872 | 6,872 | 0 | Original missingness preserved. |
| Potential excess duplicate records | 6 | 6 | 0 | Potential duplicates retained and flagged. |
| Invalid date representations | 0 | 0 | 0 | Date conversion and validation implemented. |

### Reconciliation Conclusion

The post-cleaning reconciliation was conducted to verify
that the implemented transformations did not introduce
unintended source record loss or distort the original
transaction structure.

The cleaned analytical datasets preserve source traceability,
document unresolved data quality limitations and support
subsequent analytical requirements.

Detailed reconciliation and validation results are available in:

- post_cleaning_reconciliation.csv
- data_cleaning_validation.csv

## 12. Assessment Conclusion

The primary analytical dataset has been assessed across relevant data quality dimensions.

Identified issues require controlled data preparation to support reliable operational and financial analysis.

Proposed treatments prioritise source preservation, analytical validity, transparent documentation and reproducibility.

The next project stage will implement and validate the approved data cleaning transformations.
