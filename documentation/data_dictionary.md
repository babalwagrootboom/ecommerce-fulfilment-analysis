
# E-Commerce Order Cancellations and Fulfilment Efficiency Analysis
## Data Dictionary

## 1. Purpose

This data dictionary establishes a structured reference for the fields contained in the primary analytical dataset.

It documents field definitions, proposed analytical data types, naming conventions, analytical relevance, business applications and preliminary data validation requirements.

The dictionary supports consistent data interpretation, reproducible analysis and transparent data preparation.

## 2. Dataset Information

| Attribute | Description |
| --- | --- |
| Primary dataset | Amazon Sale Report.csv |
| Source records | 128,975 |
| Original fields | 24 |
| Distinct order identifiers | 120,378 |
| Reporting period | 31 March 2022 to 29 June 2022 |
| Recorded non-missing currency | INR |
| Primary analytical levels | Order level and order-line level |
| Supporting analytical level | Product-unit level, subject to quantity interpretation |
| Technical data dictionary | data_dictionary.csv |
| Supporting notebook | notebooks/01_data_understanding.ipynb |
| Documentation status | Preliminary — subject to validation during data preparation |

Field definitions represent analytical interpretations of the available dataset rather than independently verified source-system definitions.

## 3. Naming Conventions

| Convention | Requirement | Example |
| --- | --- | --- |
| Capitalisation | Lowercase characters | amount |
| Word separation | Underscores | order_id |
| Whitespace | Remove leading and trailing spaces | sales_channel |
| Special characters | Replace with underscores where appropriate | ship_service_level |
| Field naming style | Snake case | courier_status |
| Source preservation | Retain original field names in the raw dataset | Order ID |
| Unidentified fields | Investigate before exclusion | unnamed_22 |

Standardised column names will be implemented during data preparation.

## 4. Analytical Relevance Classification

| Classification | Definition |
| --- | --- |
| Essential | Directly required to address one or more primary business questions. |
| Supporting | Provides supplementary context, segmentation or validation. |
| Conditional | Potentially useful, subject to further investigation. |
| Technical | Source metadata or unidentified fields requiring assessment before analytical use. |

## 5. Field Definitions

### 5.1 Order Identification and Transaction Information

| Original Field | Proposed Field Name | Proposed Data Type | Business Definition | Relevance |
| --- | --- | --- | --- | --- |
| index | index | Int64 | Source record index. Not a confirmed business transaction identifier. | Technical |
| Order ID | order_id | String | Identifier associated with a customer order. Multiple records may share the same identifier. | Essential |
| Date | date | Datetime | Recorded date associated with an order. | Essential |
| Status | status | String | Recorded order processing, shipment or outcome status. | Essential |
| Sales Channel | sales_channel | String | Recorded sales platform or distribution channel. The original column name contains trailing whitespace. | Supporting |
| B2B | b2b | Boolean | Indicator of whether the recorded transaction is classified as business-to-business. | Supporting |

### 5.2 Fulfilment and Shipping Information

| Original Field | Proposed Field Name | Proposed Data Type | Business Definition | Relevance |
| --- | --- | --- | --- | --- |
| Fulfilment | fulfilment | String | Recorded method responsible for fulfilling the order. | Essential |
| ship-service-level | ship_service_level | String | Recorded shipping service classification associated with the order. | Essential |
| Courier Status | courier_status | String | Recorded courier or shipment processing status. | Supporting |
| fulfilled-by | fulfilled_by | String | Additional recorded fulfilment-provider information. Exact source-system meaning requires validation. | Conditional |

### 5.3 Product Information

| Original Field | Proposed Field Name | Proposed Data Type | Business Definition | Relevance |
| --- | --- | --- | --- | --- |
| Style | style | String | Identifier associated with a product style or design. | Supporting |
| SKU | sku | String | Stock keeping unit associated with the recorded product. | Supporting |
| Category | category | String | Recorded product category or merchandise classification. | Essential |
| Size | size | String | Recorded product size classification. | Essential |
| ASIN | asin | String | Amazon Standard Identification Number associated with a product listing. | Supporting |

### 5.4 Quantity and Financial Information

| Original Field | Proposed Field Name | Proposed Data Type | Business Definition | Relevance |
| --- | --- | --- | --- | --- |
| Qty | qty | Int64 | Recorded product quantity associated with a dataset record. Its precise operational interpretation requires validation. | Supporting |
| currency | currency | String | Currency associated with the recorded monetary amount. | Essential |
| Amount | amount | Float64 | Recorded monetary amount associated with a dataset record. Its precise accounting and transaction-level meaning requires validation. | Essential |
| promotion-ids | promotion_ids | String | Recorded promotional identifiers associated with a transaction. | Conditional |

### 5.5 Geographical Information

| Original Field | Proposed Field Name | Proposed Data Type | Business Definition | Relevance |
| --- | --- | --- | --- | --- |
| ship-city | ship_city | String | Recorded shipping destination city. | Supporting |
| ship-state | ship_state | String | Recorded shipping destination state or geographical region. | Essential |
| ship-postal-code | ship_postal_code | String | Postal identifier associated with the recorded shipping destination. | Conditional |
| ship-country | ship_country | String | Recorded shipping destination country. | Supporting |

### 5.6 Unidentified Source Fields

| Original Field | Proposed Field Name | Proposed Data Type | Business Definition | Relevance |
| --- | --- | --- | --- | --- |
| Unnamed: 22 | unnamed_22 | To be determined | Unidentified source field without a confirmed business definition. | Technical |

## 6. Categorical Value Reference

### 6.1 Order Status

| Recorded Value | Preliminary Business Interpretation | Proposed Outcome Classification |
| --- | --- | --- |
| Cancelled | Recorded order cancellation | Cancelled |
| Shipped | Shipment recorded without confirmed final delivery | Final outcome unconfirmed |
| Shipped - Delivered to Buyer | Delivery to the buyer recorded | Confirmed delivered |
| Shipped - Returned to Seller | Shipment recorded as returned to the seller | Returned to seller |
| Shipped - Returning to Seller | Shipment return process underway | Return in progress |
| Shipped - Rejected by Buyer | Shipment rejected by the buyer | Rejected |
| Shipped - Lost in Transit | Shipment recorded as lost during transportation | Lost in transit |
| Shipped - Damaged | Shipment recorded as damaged | Damaged |
| Shipped - Picked Up | Shipment collection recorded | In progress |
| Shipped - Out for Delivery | Shipment undergoing delivery | In progress |
| Shipping | Shipment processing underway | In progress |
| Pending | Order processing pending | Pending |
| Pending - Waiting for Pick Up | Order awaiting collection | Pending |

The proposed classifications are preliminary and will be reviewed before implementation.

A shipped order will not automatically be classified as successfully delivered.

Returned-to-seller shipments will not automatically be interpreted as conventional post-delivery customer returns.

### 6.2 Fulfilment Methods

| Recorded Value | Preliminary Interpretation |
| --- | --- |
| Amazon | Fulfilment associated with Amazon. |
| Merchant | Fulfilment associated with the merchant. |

### 6.3 Shipping Service Levels

| Recorded Value | Preliminary Interpretation |
| --- | --- |
| Expedited | Recorded accelerated shipping service classification. |
| Standard | Recorded standard shipping service classification. |

The service-level classification does not establish actual delivery speed.

### 6.4 Product Categories

| Recorded Value | Proposed Standardised Label |
| --- | --- |
| Set | set |
| kurta | kurta |
| Western Dress | western dress |
| Top | top |
| Ethnic Dress | ethnic dress |
| Blouse | blouse |
| Bottom | bottom |
| Saree | saree |
| Dupatta | dupatta |

### 6.5 Additional Categorical Fields

| Field | Observed or Expected Values | Validation Consideration |
| --- | --- | --- |
| Size | Eleven recorded size classifications | Validate against observed source values. |
| currency | INR and missing values | Monetary calculations must account for currency availability. |
| B2B | True and False indicators | Validate Boolean representations and missing values. |
| Courier Status | Recorded courier status categories | Assess independently of order status. |
| ship-country | Recorded destination country codes | Validate country labels and missing values. |
| Sales Channel | Recorded sales channel categories | Investigate consistency and analytical relevance. |
| fulfilled-by | Recorded fulfilment-provider labels | Establish field meaning and completeness. |

## 7. Data Validation Requirements

| Proposed Field Name | Validation Requirement | Proposed Treatment or Investigation |
| --- | --- | --- |
| index | Assess uniqueness and source metadata function. | Exclude from business-level duplicate comparisons where appropriate. |
| order_id | Must be present for distinct order analysis. | Investigate missing identifiers; retain legitimate repeated identifiers. |
| date | Must contain a valid and parseable date. | Investigate invalid dates and restrict affected records from temporal analysis where necessary. |
| status | Must map to a documented order outcome classification. | Retain ambiguous or unconfirmed outcomes as separate classifications. |
| fulfilment | Must map to a recognised fulfilment method. | Standardise labels and investigate unexpected values. |
| sales_channel | Must represent a recognised recorded channel. | Standardise labels and investigate unexpected categories. |
| ship_service_level | Must map to a recognised shipping service level. | Standardise labels and investigate unexpected values. |
| style | Preserve identifier integrity. | Standardise surrounding whitespace where appropriate. |
| sku | Preserve product identifier integrity. | Investigate missing values, inconsistent formatting and potential relationships. |
| category | Must map to a recognised product category. | Standardise category labels and investigate missing values. |
| size | Must map to a recognised product size. | Standardise formatting without imposing unsupported numerical ordering. |
| asin | Preserve product listing identifier integrity. | Investigate missing or malformed identifiers. |
| courier_status | Must map to a documented courier classification where present. | Investigate missing values and consistency with order status. |
| qty | Must be numeric and integer-valued where applicable. | Investigate zero, negative, missing and non-integer quantities. |
| currency | Must identify the applicable currency for monetary aggregation. | Investigate missing currency information before financial calculations. |
| amount | Must be numeric when present. | Investigate missing, zero and negative amounts; do not automatically impute missing amounts as zero. |
| ship_city | Must represent a valid or documented unknown destination city. | Investigate spelling, capitalisation and missing values. |
| ship_state | Must represent a valid or documented unknown geographical region. | Investigate and standardise geographical labels. |
| ship_postal_code | Must preserve postal identifier integrity. | Treat as text and investigate malformed or missing values. |
| ship_country | Must represent a valid or documented unknown country. | Validate and standardise country codes. |
| promotion_ids | Preserve recorded promotional identifiers where available. | Investigate field structure before promotional analysis. |
| b2b | Must represent a valid Boolean value where present. | Standardise Boolean representations. |
| fulfilled_by | Assess field meaning, completeness and consistency. | Retain or exclude based on analytical relevance. |
| unnamed_22 | Establish source field meaning and analytical relevance. | Investigate before deciding whether to exclude. |

These requirements are preliminary validation rules rather than completed data cleaning actions.

## 8. Business Question Mapping

| Business Question | Primary Fields | Supporting Fields | Intended Application |
| --- | --- | --- | --- |
| BQ01 — Cancellation, return and unsuccessful order outcomes | order_id, status, date | qty, courier_status | Establish operational outcome metrics and historical trends. |
| BQ02 — Recorded value associated with cancelled orders | order_id, status, amount, currency | qty, date | Quantify available recorded cancellation-related monetary values. |
| BQ03 — Amazon versus merchant fulfilment | order_id, status, fulfilment | courier_status, fulfilled_by, date | Compare recorded operational outcomes across fulfilment methods. |
| BQ04 — Product and geographical cancellation patterns | order_id, status, category, size, ship_state | sku, style, asin, ship_city, ship_country, qty | Identify product and geographical segments associated with elevated cancellation rates. |
| BQ05 — Shipping service-level performance | order_id, status, ship_service_level | courier_status, fulfilment, date | Compare recorded outcomes across shipping service levels. |

## 9. Data Granularity and Identifier Requirements

| Analytical Level | Identifier or Measure | Analytical Consideration |
| --- | --- | --- |
| Order level | order_id | Count distinct order identifiers rather than individual source records. |
| Order-line level | Source record, subject to granularity validation | Use for product and segment-level analysis after duplicate assessment. |
| Product-unit level | qty | Establish the operational meaning of quantity before interpreting affected units. |
| Product level | sku or asin | Product identifiers may appear across multiple orders. |
| Geographical level | ship_state, ship_city, ship_country | Standardise geographical labels before aggregation. |
| Temporal level | date | Account for incomplete reporting periods. |

The source index is not a confirmed business primary key.

Order ID is a business identifier but is not unique at the source-record level.

No confirmed unique order-line identifier has been established.

## 10. Proposed Derived Fields

The following fields may be created during subsequent data preparation.

| Proposed Field | Proposed Data Type | Definition | Intended Application |
| --- | --- | --- | --- |
| is_cancelled | Boolean | Indicator of a recorded cancellation. | Cancellation metrics. |
| is_returned_to_seller | Boolean | Indicator of a recorded completed return-to-seller outcome. | Return-related metrics. |
| is_unsuccessful | Boolean | Indicator of an outcome classified as unsuccessful under documented eligibility rules. | Operational performance metrics. |
| outcome_classification | String | Standardised analytical classification of recorded order outcomes. | Consistent operational reporting. |
| order_year | Integer | Calendar year derived from the recorded order date. | Temporal analysis. |
| order_month | String | Calendar year and month derived from the recorded order date. | Monthly trend analysis. |
| order_week_start | Datetime | Starting date of the week containing the recorded order date. | Weekly trend analysis. |
| day_of_week | String | Day of the week derived from the recorded order date. | Temporal segmentation. |
| amount_available | Boolean | Indicator of whether a valid recorded monetary amount is available. | Financial data coverage assessment. |

Derived field definitions and eligibility rules will be finalised during data preparation and analytical methodology development.

## 11. Missing-Value Principles

| Principle | Application |
| --- | --- |
| Preserve source data | Original missing values will remain unchanged in the raw dataset. |
| Avoid unsupported imputation | Missing monetary values will not automatically be replaced with zero. |
| Evaluate analytical eligibility | Missing values may exclude records from specific calculations without excluding them from all analysis. |
| Document treatments | All implemented missing-value treatments will be recorded in the data cleaning log. |
| Report coverage | Financial and operational metrics will communicate relevant data completeness limitations. |

## 12. Known Limitations

- The original data provider's formal field definitions have not been independently verified.
- The precise accounting meaning of Amount requires further validation.
- Quantity may represent a recorded operational quantity rather than the original quantity ordered.
- Some recorded statuses do not establish a final delivery outcome.
- Return-to-seller statuses do not necessarily represent conventional customer returns.
- Separate dispatch and delivery timestamps are unavailable.
- Monetary information is incomplete for a substantial proportion of cancelled records.
- Supporting dataset relationships have not been fully validated.
- Proposed field definitions and validation requirements may be refined during subsequent analytical stages.

## 13. Supporting Technical Documentation

| Document | Purpose |
| --- | --- |
| data_assessment.md | Dataset suitability, preliminary findings and inclusion decisions. |
| data_dictionary.csv | Technical field characteristics and proposed analytical requirements. |
| data_cleaning_log.md | Documented data quality issues and implemented treatments. |
| methodology.md | Analytical definitions, KPI calculations and eligibility rules. |
| notebooks/01_data_understanding.ipynb | Reproducible technical evidence supporting data understanding and dictionary development. |

## 14. Maintenance and Version Control

The data dictionary will be reviewed and updated as additional field characteristics, data quality issues and analytical requirements are established.

Any material changes to field definitions, validation rules or analytical classifications will be documented through the project's version control process.
