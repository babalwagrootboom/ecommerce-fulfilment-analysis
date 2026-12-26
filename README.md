# E-Commerce Order Cancellations & Fulfilment Efficiency Analysis

## Project Overview

An end-to-end data analytics project investigating order
cancellations, fulfilment performance, operational risks
and recorded cancellation-related financial exposure
within historical Amazon marketplace transaction data.

The project combines data quality assessment, Python
analysis, SQL, statistical modelling and interactive
business intelligence reporting to support evidence-based
operational recommendations.

## Business Problem

E-commerce businesses require reliable visibility into
order cancellations and unsuccessful fulfilment outcomes
to identify operational risks, improve performance
measurement and support informed decision-making.

This analysis investigates whether cancellation patterns
vary across fulfilment methods, shipping service levels,
product segments and geographical classifications.

## Technologies Used

- Python
- Pandas and NumPy
- Jupyter Notebook
- SQL and SQLite
- Matplotlib and Seaborn
- SciPy and Statsmodels
- Plotly
- Streamlit
- Git and GitHub

## Dataset Overview

| Attribute | Description |
| --- | --- |
| Reporting period | March–June 2022 |
| Source transaction records | 128,975 |
| Distinct orders | 120,378 |
| Product sizes | 11 |
| Unique SKUs | 7,195 |
| Complete observed reporting months | April and May 2022 |

Source-record and distinct-order measures were maintained
separately throughout the analysis.

See [Data Source and Usage](documentation/data_source.md).

## Analytical Workflow

1. Business requirements and analytical scope.
2. Data understanding and data quality assessment.
3. Data cleaning and analytical dataset preparation.
4. KPI development and validation.
5. Exploratory data analysis.
6. SQL analysis and Python reconciliation.
7. Statistical hypothesis testing and regression modelling.
8. Interactive dashboard development.
9. Executive reporting and business recommendations.

## Key Performance Indicators

| KPI | Result |
| --- | --- |
| Total distinct orders | 120,378 |
| Fully cancelled orders | 17,185 |
| Full order cancellation rate | 14.28% |
| Cancelled source records | 18,332 |
| Source-record cancellation rate | 14.21% |
| Recorded cancelled amount | INR 6,919,284.30 |
| Financial eligibility coverage | 58.73% |
| Statistically supported associations | 8 of 8 |

## Key Findings

### Fulfilment Performance

Merchant fulfilment recorded a cancellation rate of 17.54%,
compared with 12.86% for Amazon fulfilment.

Merchant fulfilment exhibited a relative cancellation
risk of 1.36.

### Shipping Service Performance

The aggregate shipping service relationship reversed
within Amazon fulfilment, demonstrating the importance
of evaluating comparable operational populations.

### Product Performance

Set and kurta products accounted for approximately
79.60% of cancelled source records.

Size XS recorded the highest size-level cancellation rate
of 16.70%.

SKU Pareto analysis established that 25.13% of SKUs
accounted for at least 80% of recorded cancellations.

### Regional Performance

Kerala recorded a cancellation rate of 17.84%, while
Maharashtra generated the highest absolute regional
cancellation volume.

### Financial Exposure

Recorded cancellation-related monetary exposure totalled
INR 6,919,284.30.

Unequal financial eligibility coverage across fulfilment
methods limits direct monetary comparisons.

## Statistical Analysis

Eight statistical association tests were conducted.

All eight remained statistically significant following
Holm multiple-testing correction at the 0.05 significance
level.

The analysis incorporated:

- Chi-square hypothesis testing.
- Confidence intervals and relative risk estimation.
- Order-clustered logistic regression.
- Adjusted logistic regression.
- Multiple-testing correction.
- Data quality sensitivity analysis.

Statistical associations were not interpreted as causal
relationships.

## Interactive Dashboard

The Streamlit dashboard contains four analytical sections:

- Operational Overview
- Product and Regional Analysis
- Financial Exposure
- Statistical Insights

The dashboard includes interactive filters for reporting
month, fulfilment method and shipping service level.

### Executive Overview

![Executive KPI dashboard](screenshots/dashboard/01_executive_kpis.png)

### Fulfilment and Shipping Performance

![Fulfilment and shipping analysis](screenshots/dashboard/02_fulfilment_shipping.png)

### Product and Regional Performance

![Product analysis](screenshots/dashboard/05_product_analysis.png)

### Financial Exposure

![Financial exposure analysis](screenshots/dashboard/08_financial_exposure.png)

## Business Recommendations

The analysis recommends prioritising:

1. Merchant fulfilment process investigation.
2. Financial reporting completeness.
3. High-volume product category investigation.
4. SKU-level cancellation monitoring.
5. Regional operational investigation.
6. Shipping service evaluation within comparable
   fulfilment populations.
7. Improved operational status and cancellation-reason
   reporting.

## Analytical Validation

- Primary KPI validation: 20 of 20 checks passed.
- Python and SQL reconciliation: 14 of 14 checks passed.
- Statistical hypothesis tests: 8 of 8 associations supported
  following multiple-testing correction.
- Data quality sensitivity analysis confirmed stability
  of the overall fulfilment association.

## Analytical Limitations

- Historical data covering a restricted reporting period.
- Incomplete monetary information.
- Inconsistent operational outcome reporting.
- Unavailable individual cancellation reasons.
- Unequal fulfilment-service representation.
- Potential unmeasured confounding factors.

Recorded cancelled monetary amounts do not represent
confirmed financial losses or lost profit.

## Project Deliverables

| Deliverable | Location |
| --- | --- |
| Executive Summary | [View report](reports/executive_summary.md) |
| Business Recommendations | [View report](reports/business_recommendations.md) |
| Analytical Methodology | [View documentation](documentation/methodology.md) |
| KPI Dictionary | [View KPI dictionary](documentation/kpi_dictionary.csv) |
| Dashboard Documentation | [View documentation](documentation/dashboard_documentation.md) |
| Python Notebooks | [View notebooks](notebooks/) |
| SQL Analysis | [View SQL files](sql/) |
| Streamlit Application | [View application](dashboards/app.py) |
| Dashboard Screenshots | [View screenshots](screenshots/) |

## Running the Dashboard Locally

Create and activate a Python virtual environment:

```bash
python3 -m venv .venv
source .venv/bin/activate
```

Install the required dependencies:

```bash
python -m pip install -r requirements.txt
```

The dashboard requires the following locally prepared
analytical datasets:

- data/processed/cleaned_orders.csv
- data/processed/cleaned_order_lines.csv

These datasets are not distributed through the public
repository. They must be prepared using the documented
data cleaning workflow and an authorised copy of the
source data.

Once the datasets are available, run:

```bash
python -m streamlit run dashboards/app.py
```

## Project Author

Babalwa Grootboom

Independent Data Analytics Portfolio Project