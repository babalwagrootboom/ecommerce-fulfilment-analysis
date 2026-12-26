# Statistical Analysis Methodology

## 1. Analytical Purpose

Evaluate statistical evidence supporting operational
associations identified during exploratory and SQL
business analysis.

## 2. Statistical Assumptions and Parameters

| Parameter | Specification |
| --- | --- |
| Significance level | 0.05 |
| Confidence level | 95% |
| Hypothesis test direction | Two-sided or omnibus |
| Minimum segment records | 30 |
| Minimum records per binary outcome | 5 |
| Multiple-testing correction | Holm |
| Statistical software | SciPy and Statsmodels |
| Analytical database | SQLite |

## 3. Statistical Test Framework

| ID | Investigation | Statistical Method |
| --- | --- | --- |
| HT01 | Overall fulfilment association | Chi-square or Fisher exact test |
| HT02 | Overall shipping service association | Chi-square or Fisher exact test |
| HT03 | Shipping service within Amazon | Chi-square or Fisher exact test |
| HT04 | Fulfilment within standard shipping | Chi-square or Fisher exact test |
| HT05 | Product category association | Order-clustered omnibus Wald test |
| HT06 | Product size association | Order-clustered omnibus Wald test |
| HT07 | Geographical association | Order-clustered omnibus Wald test |
| HT08 | Financial eligibility association | Order-clustered omnibus Wald test |

## 4. Analytical Granularity

Distinct orders are used for fulfilment and shipping
service comparisons.

Source records are used for category, size, regional
and financial coverage investigations.

Order-clustered standard errors account for potential
dependence among source records belonging to the
same order identifier.

## 5. Effect Size Measures

| Effect Size | Interpretation |
| --- | --- |
| Rate difference | Absolute difference in percentages, expressed in percentage points |
| Relative risk | Ratio of observed outcome probabilities |
| Odds ratio | Ratio of outcome odds relative to a specified reference group |
| Adjusted odds ratio | Estimated odds ratio conditional on included model variables |

Confidence intervals for order-level proportions use
the Wilson method. Rate-difference intervals use the
Newcombe method, and relative risk intervals use an
approximate log-scale approach.

## 6. Multiple-Testing Approach

The Holm correction is applied across HT01–HT08 to
control the family-wise error rate.

Individual effect-size intervals are nominal 95%
confidence intervals rather than simultaneous intervals.

## 7. Adjusted Modelling Approach

The exploratory multivariable logistic regression model
includes combined fulfilment-service classifications,
shipping region and reporting month.

The model is restricted to April and May 2022 and
geographical classifications with sufficient observations
across the three observed fulfilment-service groups.

Amazon standard shipping is used as the reference group.

## 8. Sensitivity Analysis

The original distinct-order fulfilment comparison is
recalculated after temporarily excluding orders
associated with potential duplicate records and
operational status-conflict records.

The authoritative cleaned datasets remain unchanged.

## 9. Statistical Limitations

- The historical dataset is not a documented random sample.
- Hypotheses were motivated by previous analysis of the same dataset.
- Statistical significance does not establish causation.
- Source-record models do not assume independence within orders.
- Independence between distinct orders remains a modelling assumption.
- Available variables do not capture all potential confounding factors.
- Operational outcome reporting differs across fulfilment methods.
- Financial data eligibility is incomplete.
- Small segments may produce unstable statistical estimates.
- Adjusted model results apply to the restricted model population.
- Statistical results do not establish actual preventable cancellation volumes.