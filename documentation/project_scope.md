# E-Commerce Order Cancellations and Fulfilment Efficiency Analysis

## Project Scope

## 1. Project Overview

This project investigates historical e-commerce order data to identify patterns associated with order cancellations, returns and other unsuccessful order outcomes.

The analysis will evaluate fulfilment performance across operational, commercial and geographical dimensions to identify potential inefficiencies, quantify financial exposure and develop evidence-based recommendations for improving business performance.

The project will follow an end-to-end data analytics workflow, incorporating business requirements, data understanding, data preparation, exploratory data analysis, SQL analysis, statistical analysis, data visualisation and business reporting.

## 2. Project Objectives

- Establish reliable operational performance benchmarks.
- Quantify order cancellation rates, return rates and other unsuccessful order outcomes where supported by the available data.
- Compare the performance of Amazon and merchant fulfilment methods.
- Identify product categories, sizes and geographical regions associated with elevated cancellation rates.
- Evaluate order outcomes across different shipping service levels.
- Quantify the recorded financial value associated with cancelled orders.
- Identify operational improvement opportunities.
- Communicate analytical findings through an interactive dashboard and executive report.

## 3. Scope Definition

### 3.1 In Scope

| Scope Component | Description | Related Business Question |
| --- | --- | --- |
| Order outcome analysis | Analyse the distribution of order statuses, including cancellations, returns and other unsuccessful outcomes. | BQ01 |
| Cancellation analysis | Calculate cancellation rates and identify patterns across relevant business dimensions. | BQ01, BQ03, BQ04 |
| Return analysis | Calculate return rates and compare return patterns where identifiable return statuses are available. | BQ01, BQ03 |
| Temporal analysis | Investigate changes in order volumes, cancellation rates and unsuccessful order outcomes over time. | BQ01 |
| Financial exposure analysis | Quantify the recorded monetary value associated with cancelled orders and assess monetary data completeness. | BQ02 |
| Fulfilment analysis | Compare operational outcomes between Amazon and merchant fulfilment methods. | BQ03 |
| Product category analysis | Identify product categories associated with elevated cancellation rates. | BQ04 |
| Product size analysis | Evaluate cancellation patterns across product sizes and relevant product categories. | BQ04 |
| SKU-level analysis | Identify individual products associated with elevated cancellation volumes or rates, subject to sufficient observations. | BQ04 |
| Geographical analysis | Investigate cancellation patterns across available geographical regions. | BQ04 |
| Shipping service-level analysis | Compare order outcomes across different shipping service levels. | BQ05 |
| Courier status analysis | Examine available courier statuses to provide additional context regarding fulfilment outcomes. | BQ03, BQ05 |
| Statistical analysis | Evaluate the strength and statistical significance of associations between relevant variables and order outcomes, where assumptions are satisfied. | BQ03, BQ04, BQ05 |
| Data visualisation | Develop an interactive dashboard to communicate operational performance and analytical findings. | BQ01-BQ05 |
| Business recommendations | Develop actionable recommendations based on validated analytical findings. | BQ01-BQ05 |

### 3.2 Out of Scope

| Excluded Component | Reason for Exclusion |
| --- | --- |
| Real-time order monitoring | The project uses historical datasets rather than live transactional systems. |
| Customer sentiment analysis | Customer reviews, feedback and satisfaction survey data have not been established as available. |
| Customer-level behavioural analysis | Reliable customer identifiers and customer histories have not been established as available. |
| Production-level predictive modelling | The project primarily focuses on descriptive, diagnostic and statistical analysis. |
| Actual profit and loss calculations | Reliable order-level costs, refunds and profit margins have not been established as available. |
| Confirmed revenue loss calculations | Recorded cancelled-order values do not necessarily represent actual lost or recoverable revenue. |
| Delivery duration analysis | Accurate delivery duration calculations require validated dispatch and delivery timestamps. |
| Causal analysis | Historical observational data alone cannot establish definitive causal relationships. |
| External market analysis | Competitor performance and external market conditions are outside the primary analytical objectives. |
| Implementation of operational recommendations | The project provides recommendations but does not implement changes within a live business environment. |
| Post-implementation performance evaluation | Actual improvements cannot be measured without implementing recommendations and collecting subsequent performance data. |

## 4. Business Questions and Analytical Requirements

The analytical activities will be aligned with the primary business questions established in the business requirements document.

| ID | Business Question | Analytical Requirement | Expected Output |
| --- | --- | --- | --- |
| BQ01 | What percentage of orders are cancelled, returned or otherwise unsuccessful? | Classify order outcomes, establish valid denominators, calculate outcome rates and investigate temporal trends. | Operational KPIs, order status distributions and time-series analysis. |
| BQ02 | What is the recorded order value associated with cancelled orders? | Aggregate recorded cancelled-order values, evaluate missing monetary values and identify segments with elevated financial exposure. | Financial exposure KPIs, monetary coverage metrics and segment-level financial analysis. |
| BQ03 | How do cancellation and return rates differ between Amazon and merchant fulfilment? | Segment orders by fulfilment method, compare outcome rates and evaluate relevant statistical associations. | Fulfilment comparison tables, comparative visualisations and statistical findings. |
| BQ04 | Which product categories, sizes and geographical regions have the highest cancellation rates? | Calculate segment-level cancellation rates and volumes, apply appropriate minimum observation thresholds and rank high-risk segments. | Product and geographical rankings, heatmaps and risk prioritisation analysis. |
| BQ05 | How do order outcomes differ between shipping service levels? | Compare order outcome distributions and unsuccessful outcome rates across shipping service levels. | Shipping service comparison tables, outcome distribution charts and operational insights. |

## 5. Data Scope

### 5.1 Available Data Sources

The following datasets will be assessed during the data understanding phase to determine their relevance, quality and suitability for the analysis.

| Dataset | Potential Analytical Purpose | Proposed Inclusion |
| --- | --- | --- |
| Amazon Sale Report.csv | Order transactions, order statuses, fulfilment methods, product information, shipping details and recorded order values. | Primary dataset, subject to validation |
| Sale Report.csv | Supplementary product or inventory-related information. | Conditional |
| May-2022.csv | Supplementary product, pricing or sales information. | Conditional |
| International sale Report.csv | Supplementary international sales and geographical information. | Conditional |
| Cloud Warehouse Compersion Chart.csv | Potential warehouse-related cost and operational context. | Conditional |
| Expense IIGF.csv | Potential supplementary expenditure information. | Not currently prioritised |
| P  L March 2021.csv | Potential historical financial context. | Not currently prioritised |

The proposed dataset roles are preliminary. Final inclusion will depend on data quality, business relevance, reporting-period compatibility, data granularity and the availability of reliable relationships between datasets.

Datasets will not be combined solely because they are available.

### 5.2 Required Data Fields

| Data Field | Analytical Purpose | Related Business Question |
| --- | --- | --- |
| Order ID | Identify distinct orders and establish order-level metrics. | BQ01-BQ05 |
| Date | Investigate temporal patterns and reporting periods. | BQ01-BQ05 |
| Status | Classify order outcomes, including cancellations and returns where identifiable. | BQ01-BQ05 |
| Fulfilment | Compare Amazon and merchant fulfilment performance. | BQ03 |
| Category | Identify product categories associated with elevated cancellation rates. | BQ04 |
| SKU | Investigate individual product-level cancellation patterns. | BQ04 |
| Size | Evaluate cancellation patterns across product sizes. | BQ04 |
| Qty | Evaluate recorded order quantities and affected product units. | BQ01, BQ04 |
| Amount | Quantify recorded monetary values associated with cancelled orders. | BQ02 |
| Currency | Ensure monetary values are aggregated and interpreted appropriately. | BQ02 |
| Ship-city | Investigate city-level cancellation patterns. | BQ04 |
| Ship-state | Investigate regional cancellation patterns. | BQ04 |
| Ship-country | Establish geographical coverage and country-level segmentation. | BQ04 |
| Ship-postal-code | Support more granular geographical analysis where appropriate. | BQ04 |
| Ship-service-level | Compare order outcomes across shipping service levels. | BQ05 |
| Courier Status | Provide supplementary context regarding shipment and fulfilment outcomes. | BQ03, BQ05 |

Field names, definitions and availability will be confirmed during the data understanding phase and documented in the data dictionary.

### 5.3 Unit of Analysis

| Analytical Level | Definition | Purpose |
| --- | --- | --- |
| Order level | One distinct customer order identified by a unique Order ID. | Calculate order-level cancellation rates and operational KPIs. |
| Order-line level | An individual product line associated with an order, subject to validation of the dataset structure. | Analyse product categories, sizes, SKUs and line-level outcomes. |
| Product-unit level | Individual product quantities represented by the quantity field. | Assess the number of product units associated with unsuccessful outcomes. |
| Segment level | Aggregated observations grouped by fulfilment method, product category, size, geographical region or shipping service level. | Compare operational performance across business dimensions. |
| Temporal level | Observations aggregated by an appropriate reporting period, such as day, week or month. | Identify changes in operational performance over time. |

The underlying data granularity will be validated before calculating KPIs. Individual dataset rows will not automatically be treated as distinct orders.

Orders containing multiple product lines or mixed order outcomes will be classified using documented business rules.

### 5.4 Reporting Period

The analytical reporting period will be determined by the earliest and latest valid order dates within the primary dataset.

Supporting datasets will only be incorporated where their reporting periods are compatible with the analytical objectives.

Incomplete reporting periods will be identified and considered when interpreting temporal trends.

## 6. Key Performance Indicators

The following KPIs are proposed for the analysis. Final definitions, eligibility rules and calculation methodologies will be documented in the analytical methodology following data validation.

| KPI | Proposed Definition or Calculation | Business Purpose | Related Business Question |
| --- | --- | --- | --- |
| Total orders | Count of distinct valid Order IDs. | Establish the overall order volume. | BQ01 |
| Total order lines | Count of valid order-line records. | Establish the volume of individual order lines. | BQ01, BQ04 |
| Fully cancelled orders | Count of distinct orders for which all relevant order lines are classified as cancelled. | Measure complete order cancellations. | BQ01 |
| Partially cancelled orders | Count of distinct orders containing both cancelled and non-cancelled order lines with known outcomes. | Identify orders affected by partial cancellations. | BQ01 |
| Order cancellation rate | Fully cancelled orders divided by orders with a determinable cancellation classification, multiplied by 100. | Measure the prevalence of complete order cancellations. | BQ01, BQ03, BQ04 |
| Any-cancellation rate | Orders containing at least one confirmed cancelled line divided by orders with a determinable any-cancellation classification, multiplied by 100. | Measure the proportion of orders affected by cancellations. | BQ01, BQ03 |
| Order-line cancellation rate | Cancelled order lines divided by order lines with a determinable cancellation classification, multiplied by 100. | Evaluate cancellation patterns at product and segment level. | BQ04 |
| Returned orders | Count of distinct orders containing at least one confirmed returned order line. | Measure the volume of orders affected by returns. | BQ01, BQ03 |
| Return rate | Returned orders divided by the validated population of return-eligible orders, multiplied by 100. | Evaluate return performance. | BQ01, BQ03 |
| Unsuccessful order rate | Distinct orders meeting the defined unsuccessful outcome criteria divided by eligible orders with determinable outcomes, multiplied by 100. | Evaluate overall unsuccessful order performance. | BQ01, BQ05 |
| Successful fulfilment rate | Orders meeting validated successful fulfilment criteria divided by eligible orders with determinable fulfilment outcomes, multiplied by 100. | Evaluate successful operational outcomes. | BQ03, BQ05 |
| Recorded cancelled-order value | Sum of available recorded monetary values associated with cancelled order lines, grouped by currency. | Quantify recorded financial exposure associated with cancellations. | BQ02 |
| Average recorded cancelled-line value | Recorded cancelled-order value divided by cancelled order lines with known monetary values, calculated separately by currency. | Assess the average recorded monetary value of cancelled order lines. | BQ02 |
| Monetary data coverage | Cancelled order lines with known monetary values divided by all cancelled order lines, multiplied by 100. | Assess the completeness of financial exposure calculations. | BQ02 |
| Cancellation contribution | Cancelled order lines within a segment divided by all cancelled order lines, multiplied by 100. | Identify segments contributing most to overall cancellation volumes. | BQ04 |

### 6.1 KPI Calculation Principles

- Order-level and order-line-level metrics will be distinguished clearly.
- Unknown, ambiguous and incomplete order outcomes will not automatically be classified as successful.
- Cancellation and return rates will use explicitly defined and appropriate denominators.
- Return rates will only be calculated where return statuses and return-eligible populations can be reliably identified.
- Unsuccessful order rates will avoid double-counting orders with multiple unsuccessful outcomes.
- Segment-level rates will be interpreted alongside observation volumes.
- Monetary values expressed in different currencies will not be combined without a validated conversion methodology.
- Missing monetary values will not automatically be replaced with zero.
- All exclusions and classification rules will be documented.
- KPI calculations will be validated for accuracy and consistency across Python, SQL and dashboard outputs.

## 7. Analytical Methodology

The project will follow a structured analytical workflow.

| Phase | Analytical Activity | Expected Outcome |
| --- | --- | --- |
| 1. Business understanding | Define the business problem, objectives, stakeholders, requirements and project scope. | Approved analytical direction and documented business requirements. |
| 2. Data understanding | Inspect available datasets, assess data relevance, identify data granularity and establish data relationships. | Data inventory and preliminary data assessment. |
| 3. Data quality assessment | Investigate missing values, duplicate records, inconsistent categories, invalid values and data type issues. | Documented data quality findings. |
| 4. Data preparation | Clean, standardise, transform and validate relevant datasets. | Analysis-ready datasets and data cleaning documentation. |
| 5. Exploratory data analysis | Investigate distributions, trends, patterns, anomalies and relationships between variables. | Preliminary findings and exploratory visualisations. |
| 6. KPI analysis | Calculate and validate operational and financial performance indicators. | Reliable performance benchmarks. |
| 7. SQL analysis | Perform structured queries, aggregations, segmentation and comparative analysis. | Reproducible SQL scripts and analytical outputs. |
| 8. Statistical analysis | Evaluate relevant associations, statistical significance and effect sizes where appropriate. | Statistically supported findings and documented limitations. |
| 9. Risk prioritisation | Identify segments associated with elevated cancellation rates, volumes and financial exposure. | Prioritised operational investigation opportunities. |
| 10. Dashboard development | Develop interactive visualisations, filters and performance summaries. | Interactive management dashboard. |
| 11. Business reporting | Interpret findings and develop evidence-based recommendations. | Executive summary and business recommendations. |
| 12. Validation and documentation | Validate analytical outputs, document limitations and ensure reproducibility. | Completed and validated portfolio project. |

## 8. Tools and Technologies

| Tool or Technology | Application |
| --- | --- |
| Visual Studio Code | Primary development environment and project documentation. |
| Python | Data preparation, exploratory analysis, statistical analysis and automation. |
| Pandas | Data manipulation, cleaning, transformation and aggregation. |
| NumPy | Numerical operations and analytical calculations. |
| Jupyter Notebook | Interactive analysis and reproducible analytical documentation. |
| DuckDB | Local analytical database and SQL-based analysis. |
| SQL | Data querying, aggregation, segmentation and KPI validation. |
| Matplotlib | Exploratory and static data visualisations. |
| Seaborn | Statistical visualisations and comparative analysis. |
| Plotly | Interactive data visualisations. |
| SciPy | Statistical hypothesis testing. |
| Statsmodels | Supplementary statistical analysis where appropriate. |
| Streamlit | Interactive management dashboard development. |
| Git | Version control and project change tracking. |
| GitHub | Portfolio presentation and project repository hosting. |
| Markdown | Business documentation, analytical methodology and reporting. |

## 9. Project Deliverables

| ID | Deliverable | Description | Expected Format |
| --- | --- | --- | --- |
| D01 | Business requirements document | Business problem, objectives, stakeholders and primary business questions. | Markdown |
| D02 | Project scope document | Analytical boundaries, methodology, assumptions and expected outputs. | Markdown |
| D03 | Data assessment | Dataset inventory, relevance assessment and preliminary data quality findings. | Markdown / Jupyter Notebook |
| D04 | Data dictionary | Field definitions, data types, business meanings and analytical purposes. | Markdown / CSV |
| D05 | Data cleaning log | Documentation of identified data quality issues, cleaning decisions and justifications. | Markdown |
| D06 | Cleaned analytical datasets | Validated order-level and order-line-level datasets where supported by the source data. | CSV |
| D07 | Analytical methodology | KPI definitions, classification rules, analytical procedures and validation methods. | Markdown |
| D08 | Exploratory data analysis | Documented investigation of distributions, trends and operational patterns. | Jupyter Notebook |
| D09 | SQL analysis | Reproducible queries addressing the primary business questions. | SQL |
| D10 | Statistical analysis | Relevant hypothesis tests, effect sizes and risk prioritisation analysis. | Jupyter Notebook |
| D11 | Management dashboard | Interactive operational and financial performance visualisations. | Streamlit |
| D12 | Executive summary | Concise communication of key findings and business implications. | Markdown |
| D13 | Business recommendations | Evidence-based and prioritised operational recommendations. | Markdown |
| D14 | Data validation report | Verification of data quality, KPI accuracy and consistency across analytical tools. | Jupyter Notebook / Markdown |
| D15 | Portfolio documentation | Project overview, methodology, findings, limitations and reproduction instructions. | GitHub README |
| D16 | Dashboard screenshots | Visual representation of the completed dashboard for portfolio presentation. | PNG |

## 10. Dashboard Scope

The interactive dashboard will be designed to support management-level decision-making and operational investigation.

| Dashboard Section | Key Content | Related Business Question |
| --- | --- | --- |
| Executive overview | Total orders, cancellation rates, return rates, unsuccessful order rates and key operational trends. | BQ01 |
| Order outcome analysis | Order status distributions, cancellation patterns and temporal trends. | BQ01 |
| Financial exposure | Recorded cancelled-order values, monetary coverage and financial exposure by relevant segments. | BQ02 |
| Fulfilment performance | Comparison of Amazon and merchant fulfilment outcomes. | BQ03 |
| Product performance | Cancellation rates and volumes across categories, sizes and SKUs. | BQ04 |
| Geographical performance | Regional cancellation rates, volumes and high-risk geographical segments. | BQ04 |
| Shipping service performance | Comparison of order outcomes across shipping service levels. | BQ05 |
| Operational risk overview | Prioritisation of segments based on cancellation rates, volumes and recorded financial exposure. | BQ02-BQ05 |

### 10.1 Proposed Dashboard Filters

| Filter | Purpose |
| --- | --- |
| Date range | Investigate performance within selected reporting periods. |
| Fulfilment method | Compare Amazon and merchant fulfilment. |
| Product category | Investigate category-specific performance. |
| Product size | Identify size-related cancellation patterns. |
| Geographical region | Investigate regional operational performance. |
| Shipping service level | Evaluate shipping service performance. |
| Order outcome | Focus on selected order status categories where appropriate. |

Dashboard sections and filters will be finalised after the available data fields and analytical findings have been validated.

Filters will be applied using documented eligibility and denominator rules to avoid misleading KPI calculations.

## 11. Project Assumptions

| ID | Assumption | Validation Requirement |
| --- | --- | --- |
| A01 | The Amazon Sale Report dataset contains relevant historical e-commerce order information. | Inspect dataset structure and business relevance. |
| A02 | Order IDs can be used to identify distinct orders. | Assess missing identifiers, repeated identifiers and data granularity. |
| A03 | Available order statuses can be classified into meaningful operational outcome categories. | Inspect unique status values and establish classification rules. |
| A04 | Return-related statuses may be available within the primary dataset. | Confirm return status definitions and determine whether valid return rates can be calculated. |
| A05 | Amazon and merchant fulfilment methods can be distinguished. | Inspect fulfilment field values and completeness. |
| A06 | Product categories, sizes and geographical information support meaningful segmentation. | Assess field completeness, consistency and observation volumes. |
| A07 | Recorded monetary values provide a partial measure of financial exposure. | Validate monetary field definitions, currencies and missing-value patterns. |
| A08 | Available order dates support temporal analysis. | Validate date formats, reporting periods and completeness. |
| A09 | Supporting datasets may provide additional analytical context. | Assess reporting-period compatibility, data quality and potential join relationships. |
| A10 | Historical patterns may provide useful operational insights. | Interpret findings within the limitations of the available reporting period. |

Assumptions will be reviewed throughout the project and revised where the available evidence does not support them.

## 12. Project Constraints and Limitations

| Constraint or Limitation | Potential Analytical Impact | Proposed Mitigation |
| --- | --- | --- |
| Historical data | Findings may not reflect current operational conditions. | Clearly document the reporting period and avoid unsupported generalisations. |
| Missing values | Incomplete information may affect KPI accuracy and analytical coverage. | Assess missing-value patterns and document appropriate treatments. |
| Duplicate or repeated records | Incorrect record handling may inflate order volumes or distort performance metrics. | Validate data granularity and distinguish legitimate repeated orders from erroneous duplicates. |
| Inconsistent order statuses | Outcome classification may be unreliable. | Standardise status values and establish documented classification rules. |
| Limited return information | Return rates may not be measurable reliably. | Assess return-related fields and report unavailable metrics transparently. |
| Missing monetary values | Financial exposure may be underestimated or incomplete. | Report monetary data coverage alongside recorded values. |
| Multiple currencies | Monetary aggregations may be misleading. | Analyse monetary values separately by currency unless validated conversion is possible. |
| Limited operational timestamps | Actual fulfilment speed and delivery duration may not be measurable. | Use validated status-based performance indicators and disclose their limitations. |
| Small segment sizes | Cancellation rates may be unstable or misleading. | Report observation counts and apply justified minimum sample thresholds. |
| Incompatible supporting datasets | Dataset joins may introduce duplication or incorrect relationships. | Validate join keys, cardinality and reporting-period compatibility. |
| Limited cancellation reason information | Definitive root causes may not be identifiable. | Distinguish observed associations from confirmed causes. |
| Observational data | Statistical associations do not establish causation. | Use appropriate statistical methods and cautious interpretation. |
| Data licensing and privacy | Raw or processed datasets may not be suitable for public distribution. | Verify licensing, remove sensitive information and restrict publication where necessary. |

## 13. Project Risks

| Risk ID | Project Risk | Potential Impact | Mitigation Strategy |
| --- | --- | --- | --- |
| R01 | Incorrect identification of the unit of analysis. | Inaccurate order counts and cancellation rates. | Validate dataset granularity before calculating KPIs. |
| R02 | Incorrect order outcome classification. | Misleading operational performance metrics. | Document and validate status classification rules. |
| R03 | Insufficient return-related information. | Inability to fully address return-related business questions. | Conduct an early feasibility assessment and document unsupported metrics. |
| R04 | Incorrect treatment of missing monetary values. | Distorted financial exposure calculations. | Preserve unknown values and report monetary coverage. |
| R05 | Inappropriate dataset joins. | Duplicate records and inaccurate aggregations. | Validate join relationships and reconcile record counts. |
| R06 | Misinterpretation of statistical findings. | Unsupported business conclusions. | Evaluate statistical assumptions, effect sizes and practical significance. |
| R07 | Inconsistent KPI definitions across analytical tools. | Conflicting results between Python, SQL and the dashboard. | Establish central KPI definitions and reconcile analytical outputs. |
| R08 | Scope expansion beyond the primary business questions. | Increased project complexity and delayed completion. | Maintain requirements traceability and document scope changes. |
| R09 | Publication of restricted or sensitive data. | Privacy or licensing violations. | Review data permissions and repository contents before publication. |
| R10 | Insufficient project documentation. | Reduced reproducibility and portfolio credibility. | Maintain documentation throughout the analytical workflow. |

## 14. Project Milestones

| Milestone | Description | Completion Criteria |
| --- | --- | --- |
| M01 | Project environment setup | Project structure, virtual environment, dependencies and version control are configured. |
| M02 | Business understanding | Business requirements and project scope are documented. |
| M03 | Data understanding | Available datasets, relevant fields and data granularity are assessed. |
| M04 | Data preparation | Data quality issues are addressed and analytical datasets are validated. |
| M05 | Analytical methodology | KPI definitions, outcome classifications and analytical procedures are established. |
| M06 | Exploratory analysis | Preliminary trends, distributions and operational patterns are identified. |
| M07 | SQL analysis | Structured queries addressing the business questions are completed and validated. |
| M08 | Statistical and advanced analysis | Relevant statistical associations and operational risk segments are evaluated. |
| M09 | Dashboard development | Interactive management dashboard is developed and tested. |
| M10 | Business reporting | Findings, business implications and recommendations are documented. |
| M11 | Final validation | Analytical outputs are reconciled and reproducibility is verified. |
| M12 | Portfolio publication | Final documentation, code and permitted project outputs are published to GitHub. |

## 15. Project Acceptance Criteria

The project will be considered complete when the following acceptance criteria have been satisfied.

| ID | Acceptance Criterion | Validation Method |
| --- | --- | --- |
| AC01 | Business requirements and project scope are clearly documented. | Review project documentation. |
| AC02 | Relevant datasets and data fields are identified and documented. | Review data assessment and data dictionary. |
| AC03 | Data quality issues and cleaning decisions are documented. | Review data cleaning log and validation outputs. |
| AC04 | Analytical datasets are cleaned and validated. | Execute data quality and reconciliation checks. |
| AC05 | Operational and financial KPIs are consistently defined. | Review analytical methodology and KPI calculations. |
| AC06 | All five primary business questions are addressed. | Review requirements traceability and analytical findings. |
| AC07 | Unsupported business questions or metrics are explicitly identified and justified. | Review feasibility assessment and limitations documentation. |
| AC08 | Python and SQL calculations produce consistent results when equivalent definitions and filters are applied. | Reconcile analytical outputs. |
| AC09 | Statistical findings are interpreted appropriately. | Review statistical assumptions, effect sizes and limitations. |
| AC10 | An interactive management dashboard is developed and validated. | Test dashboard visualisations, filters and KPI calculations. |
| AC11 | Business recommendations are supported by analytical evidence. | Review executive summary and recommendations. |
| AC12 | Analytical assumptions, constraints and limitations are documented. | Review methodology and final report. |
| AC13 | The analytical workflow is reproducible. | Re-run notebooks and scripts using the documented environment. |
| AC14 | Published repository contents comply with data licensing and privacy requirements. | Review repository contents before publication. |
| AC15 | The final project is professionally presented on GitHub. | Review repository structure, README and dashboard screenshots. |

## 16. Scope Change Management

Any changes to the project scope will be evaluated against the established business objectives, primary business questions, data availability and project constraints.

Scope changes will be documented where they affect:

- Business questions.
- Dataset inclusion or exclusion.
- KPI definitions.
- Analytical methodology.
- Project deliverables.
- Project assumptions and limitations.
- Dashboard requirements.

Additional analytical activities will only be incorporated where they provide meaningful business value and remain feasible within the available data and project resources.

## 17. Expected Business Value

| Business Area | Expected Value |
| --- | --- |
| Operational efficiency | Identify operational segments requiring targeted investigation and potential process improvement. |
| Fulfilment management | Support evidence-based comparisons between Amazon and merchant fulfilment methods. |
| Financial management | Improve visibility into recorded monetary exposure associated with order cancellations. |
| Product management | Identify product categories, sizes and SKUs associated with elevated cancellation rates. |
| Regional sales management | Identify geographical markets requiring further operational investigation. |
| Logistics management | Evaluate shipping service-level performance and unsuccessful order patterns. |
| Strategic decision-making | Support the prioritisation of operational improvement initiatives using validated analytical evidence. |
| Performance monitoring | Establish documented operational benchmarks for potential future performance evaluation. |

The project is intended to support evidence-based decision-making. Actual financial savings, operational improvements and reductions in cancellation rates cannot be confirmed without implementing recommendations and measuring subsequent business performance.
