# Interactive Dashboard Documentation

## 1. Dashboard Objective

The dashboard provides interactive monitoring and investigation
of e-commerce order cancellations, fulfilment performance,
product and regional cancellation patterns, and recorded
cancellation-related financial exposure.

## 2. Technology

- Python
- Pandas
- Streamlit
- Plotly
- Visual Studio Code

## 3. Analytical Data Sources

- cleaned_orders.csv
- cleaned_order_lines.csv
- Validated statistical analysis findings

## 4. Dashboard Sections

- Operational Overview
- Product and Regional Analysis
- Financial Exposure
- Statistical Insights

## 5. Interactive Functionality

The dashboard supports filtering by reporting month,
fulfilment method and shipping service level.

SKU comparative rankings can be evaluated using alternative
minimum-volume eligibility thresholds.

## 6. Analytical Granularity

Distinct-order metrics and source-record metrics are calculated
separately to prevent inappropriate aggregation.

## 7. Validation

Dashboard outputs were reconciled against previously validated
Python and SQL analytical results.

Validation status: Completed successfully.

## 8. Limitations

- Historical data covering a restricted reporting period.
- Incomplete March and June reporting periods.
- Unequal financial eligibility coverage.
- Recorded monetary values do not establish actual losses.
- Statistical associations do not establish causation.
- Statistical findings are fixed and are not dynamically
  recalculated using dashboard filters.

## 9. Conclusion

The dashboard translates validated analytical findings into
an interactive business intelligence interface, enabling
stakeholders to explore operational performance and identify
segments requiring further investigation.