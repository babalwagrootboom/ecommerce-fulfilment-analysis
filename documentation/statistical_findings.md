# Statistical Analysis Findings

## E-Commerce Order Cancellations and Fulfilment Efficiency Analysis

## 1. Assessment Information

| Attribute | Description |
| --- | --- |
| Analysis stage | Statistical analysis and hypothesis testing |
| Analytical notebook | 07_statistical_analysis.ipynb |
| Distinct orders | 120,378 |
| Source records | 128,975 |
| Significance level | 0.05 |
| Confidence level | 95% |
| Multiple-testing adjustment | Holm correction |

## 2. Hypothesis Testing Results

| ID | Investigation | Adjusted P-Value | Statistical Decision |
| --- | --- | --- | --- |
| HT01 | Overall fulfilment association | 3.916 × 10⁻¹⁰⁰ | Reject H₀ |
| HT02 | Overall shipping service association | 8.085 × 10⁻⁸² | Reject H₀ |
| HT03 | Shipping service within Amazon | 8.411 × 10⁻¹⁷ | Reject H₀ |
| HT04 | Fulfilment within standard shipping | 4.603 × 10⁻²⁹ | Reject H₀ |
| HT05 | Product category association | 8.214 × 10⁻¹⁰ | Reject H₀ |
| HT06 | Product size association | 1.029 × 10⁻²¹ | Reject H₀ |
| HT07 | Geographical association | 1.029 × 10⁻²¹ | Reject H₀ |
| HT08 | Financial eligibility association | 1.936 × 10⁻²¹⁶ | Reject H₀ |

## 3. Distinct-Order Effect Sizes

| ID | Rate Difference (Percentage Points) | 95% Confidence Interval | Relative Risk |
| --- | --- | --- | --- |
| HT01 | +4.68 pp | 4.23 to 5.14 pp | 1.36 |
| HT02 | +4.19 pp | 3.75 to 4.64 pp | 1.32 |
| HT03 | −8.62 pp | −9.71 to −7.21 pp | 0.34 |
| HT04 | +13.19 pp | 11.75 to 14.33 pp | 4.03 |

## 4. Clustered Statistical Findings

| Investigation | Statistical Finding | Business Implication |
| --- | --- | --- |
| Product categories | HT05: Statistically significant association across eight eligible categories (adjusted p = 8.214e-10). Set and kurta products exhibited the highest eligible cancellation rates. | Prioritise investigation of high-volume product categories. |
| Product sizes | HT06: Statistically significant association across 11 size classifications (adjusted p = 1.029e-21). Size XS exhibited 14.87% higher cancellation odds than size M. | Investigate size-specific availability, product composition and customer preferences. |
| Geographical regions | HT07: Statistically significant association across 36 eligible regional classifications (adjusted p = 1.029e-21). Himachal Pradesh, Mizoram and Kerala exhibited elevated cancellation rates. | Prioritise regional investigations while accounting for transaction volumes and fulfilment composition. |
| Financial information coverage | HT08: Statistically significant association (adjusted p = 1.936e-216). Merchant-fulfilled cancelled records had 3.09 times the odds of financial eligibility compared with Amazon. | Improve financial reporting completeness and account for unequal coverage when comparing cancellation-related monetary exposure. |

## 5. Adjusted Logistic Regression

| Attribute | Result |
| --- | --- |
| Number of model orders | 81,090 |
| Number of eligible regions | 19 |
| Reference group | Amazon standard |
| Adjustment variables | Shipping region and reporting month |
| Reporting months | April and May 2022 |
| Model convergence | Model fitted using 6 IRLS iterations; convergence flag not displayed |
| Model family | Binomial |
| Link function | Logit |
| Covariance type | HC1 robust standard errors |
| Pseudo R-squared (Cox-Snell) | 0.006099 |

| Comparison | Adjusted Odds Ratio | 95% Confidence Interval |
| --- | --- | --- |
| Amazon expedited vs Amazon standard | 3.2383 | 2.2561–4.6482 |
| Merchant standard vs Amazon standard | 4.6073 | 3.2081–6.6168 |

## 6. Statistical Sensitivity Analysis

| Scenario | Included Orders | Rate Difference (PP) | Relative Risk |
| --- | --- | --- | --- |
| Original population | 120,378 | 4.6841 | 1.3642 |
| Exclude potential duplicate orders | 120,372 | 4.6868 | 1.3645 |
| Exclude status-conflict orders | 120,170 | 4.6522 | 1.3609 |
| Exclude both flagged groups | 120,164 | 4.6549 | 1.3611 |

Sensitivity assessment: The direction and magnitude of the
fulfilment association remained stable across all exclusion
scenarios. Excluding all 214 flagged orders reduced the
baseline cancellation rate difference by only 0.0293
percentage points. These findings indicate that the overall
fulfilment comparison is robust to the tested data quality
exclusions and provide no statistical justification for
permanently removing flagged records on this basis alone.

## 7. Statistical Validation

| Validation Stage | Expected Checks | Checks Passed |
| --- | ---: | ---: |
| Baseline validation | 9 | 9 |
| Statistical validation | 14 | 14 |
| Total | 23 | 23 |

## 8. Business Implications

| ID | Business Implication | Supporting Statistical Evidence |
| --- | --- | --- |
| SI01 | Evaluate fulfilment-related cancellation differences. | Merchant fulfilment exhibited a 4.68 percentage point higher cancellation rate than Amazon (RR = 1.36). The association remained statistically significant following Holm correction and robust across sensitivity scenarios. |
| SI02 | Assess shipping strategies within comparable fulfilment populations. | Within Amazon fulfilment, standard shipping exhibited an 8.62 percentage point lower cancellation rate than expedited shipping. Adjusted logistic regression indicated 3.24 times higher cancellation odds for Amazon expedited shipping relative to Amazon standard. |
| SI03 | Investigate elevated cancellation risk across product segments. | Product category and size associations remained statistically significant following Holm correction. Set and kurta products exhibited elevated cancellation rates, while size XS had 14.87% higher cancellation odds than size M. |
| SI04 | Investigate regional operational differences. | Cancellation rates differed significantly across 36 eligible geographical classifications. Himachal Pradesh (18.53%), Mizoram (18.42%) and Kerala (17.84%) exhibited elevated cancellation rates. |
| SI05 | Improve financial information completeness. | Financial eligibility coverage was 49.08% for Amazon and 74.86% for merchant fulfilment. Cancelled merchant-fulfilled records had 3.09 times the odds of financial eligibility (95% CI: 2.88–3.31). |

## 9. Conclusion

All eight statistical association tests remained significant
following Holm multiple-testing correction at the 0.05
significance level.

Merchant fulfilment exhibited a 4.68 percentage point higher
cancellation rate than Amazon fulfilment, corresponding to
a relative risk of 1.36. The aggregate shipping service
relationship reversed within Amazon fulfilment, highlighting
the importance of accounting for fulfilment composition.

After adjusting for geographical region and reporting month,
Amazon expedited and merchant standard shipping exhibited
3.24 and 4.61 times the cancellation odds of Amazon standard
shipping, respectively.

Statistically significant associations were also identified
across product categories, product sizes, geographical
classifications and financial eligibility coverage.

Sensitivity analysis demonstrated that the overall fulfilment
association remained robust across alternative data quality
exclusion scenarios, with changes from the baseline rate
difference not exceeding 0.032 percentage points.

The principal analytical limitations include unequal financial
information coverage, incomplete operational outcome reporting,
unequal fulfilment-service representation, restricted regression
coverage, limited model explanatory power and unmeasured
confounding factors.

The findings provide statistical evidence to support targeted
operational investigations, improved reporting practices and
evidence-based business decisions. However, statistical
significance does not establish causation or guarantee
practical business significance.