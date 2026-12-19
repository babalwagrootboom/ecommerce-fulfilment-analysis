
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
| Cleaning implementation status | Completed |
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
| DQ01 | Retain missing monetary amounts and report financial coverage. | Unsupported imputation could distort financial metrics. | Implemented — missing amounts retained. |
| DQ02 | Investigate duplicate candidates before removing confirmed redundant records. | Identical business records may represent legitimate transactions. | Reviewed — potential duplicates flagged and retained. |
| DQ03 | Establish separate order-level and order-line-level datasets. | Multiple records may legitimately belong to one order. | Implemented — separate analytical datasets created. |
| DQ04 | Preserve missing courier information and establish an unknown classification where appropriate. | Missing shipment information does not establish a failed shipment. | Implemented — missing courier statuses classified as Unknown. |
| DQ05 | Convert valid dates and investigate unparseable values. | Temporal analysis requires valid date representations. | Implemented — date conversion and validity assessment completed. |
| DQ06 | Retain records with missing geographical information and document analytical eligibility. | Records may remain valid for non-geographical metrics. | Implemented — missing geographical labels classified as Unknown where appropriate. |
| DQ07 | Investigate monetary outliers without automatic removal. | Unusual amounts may represent legitimate transactions. | Reviewed — monetary outliers retained where justified. |
| DQ08 | Standardise surrounding whitespace and categorical capitalisation. | Equivalent classifications should be represented consistently. | Implemented — categorical labels standardised. |
| DQ09 | Standardise verified geographical variants. | Consistent geographical labels support accurate aggregation. | Implemented — geographical labels standardised. |
| DQ10 | Document reporting coverage and use comparable temporal measures. | Incomplete months may distort absolute-volume comparisons. | Documented — comparable temporal analysis deferred to analytical stage. |
| DQ11 | Establish documented order outcome classifications. | Ambiguous statuses must not automatically be interpreted as successful or unsuccessful. | Implemented — operational outcome classifications established. |
| DQ12 | Exclude technical fields from analytical use where justified. | Unidentified fields may provide no confirmed business value. | Implemented — unidentified technical field excluded. |
| DQ13 | Preserve postal identifiers as text and investigate malformed values. | Postal codes are identifiers rather than numerical measures. | Implemented — postal identifiers preserved as text. |
| DQ14 | Investigate unusual quantities against order statuses. | Zero quantities may represent legitimate operational conditions. | Reviewed — legitimate zero-quantity records retained. |
| DQ15 | Implement a consistent snake_case naming convention. | Improves compatibility across Python, SQL and dashboard development. | Implemented — snake_case naming convention applied. |

## 7. Financial Data Quality Assessment

| Metric | Assessment Result |
| --- | ---: |
| Cancelled source records | 18,332 |
| Cancelled records with available monetary amounts | 10,766 |
| Cancelled records with missing monetary amounts | 7,566 |
| Monetary information coverage | 58.73% |
| Cancelled records with usable amount and currency | 10,766 |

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

This section will be populated during Step 9.

| Action ID | Related Issue | Transformation Implemented | Before | After | Records Affected | Validation Result |
| --- | --- | --- | --- | --- | --- | --- |
| CL01 | Pending | Pending | Pending | Pending | Pending | Pending |

No cleaning transformations have been implemented during the data quality assessment stage.

## 11. Post-Cleaning Reconciliation

This section will be completed following data preparation.

| Metric | Before Cleaning | After Cleaning | Difference | Explanation |
| --- | ---: | ---: | ---: | --- |
| Total records | 128,975 | Pending | Pending | Pending |
| Original or retained fields | 24 | Pending | Pending | Pending |
| Distinct order identifiers | Pending verification | Pending | Pending | Pending |
| Missing monetary amounts | Pending verification | Pending | Pending | Pending |
| Potential duplicate records | Pending verification | Pending | Pending | Pending |
| Invalid dates | Pending verification | Pending | Pending | Pending |

## 12. Assessment Conclusion

The primary analytical dataset has been assessed across relevant data quality dimensions.

Identified issues require controlled data preparation to support reliable operational and financial analysis.

Proposed treatments prioritise source preservation, analytical validity, transparent documentation and reproducibility.

The next project stage will implement and validate the approved data cleaning transformations.
