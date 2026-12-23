# Exploratory Data Analysis Findings

## 1. Assessment Information

| Attribute | Description |
| --- | --- |
| Project | E-Commerce Order Cancellations and Fulfilment Efficiency Analysis |
| Analysis stage | Exploratory data analysis |
| Primary dataset | Amazon Sale Report |
| Reporting period | 31 March 2022 – 29 June 2022 |
| Distinct orders | 120,378 |
| Source records | 128,975 |
| Analytical tools | Python, Pandas, NumPy, Matplotlib and Seaborn |
| Analytical notebook | 05_exploratory_data_analysis.ipynb |

## 2. Executive Performance Summary

| Performance Indicator | Result |
| --- | ---: |
| Distinct orders | 120,378 |
| Fully cancelled orders | 17,185 |
| Full order cancellation rate | 14.28% |
| Cancelled source records | 18,332 |
| Source-record cancellation rate | 14.21% |
| Orders with recorded return-to-seller outcomes | 1,851 |
| Orders with other unsuccessful fulfilment outcomes | 16 |
| Orders with any recorded unsuccessful outcome | 19,052 |
| Recorded cancellation-related monetary value | INR 6,919,284.30 |
| Financial eligibility coverage | 58.73% |

## 3. Primary Business Question Findings

| ID | Business Question | Principal Finding | Business Implication |
| --- | --- | --- | --- |
| BQ01 | What percentage of orders are cancelled, returned or otherwise unsuccessful? | 14.28% of distinct orders were fully cancelled, 1.54% had recorded return-to-seller outcomes, 0.11% had returns in progress and 0.01% had other unsuccessful fulfilment outcomes. Overall, 15.83% had at least one recorded unsuccessful outcome, including cancellations. | Establish operational performance benchmarks. |
| BQ02 | What is the recorded order value associated with cancelled orders? | INR 6,919,284.30, with financial eligibility coverage of 58.73%. | Prioritise investigation of cancellation-related financial exposure. |
| BQ03 | How do cancellation and return rates differ between fulfilment methods? | Merchant fulfilment recorded a cancellation rate of 17.54% and a return-to-seller share of 5.09%, compared with 12.86% and 0.00%, respectively, for Amazon fulfilment. | Investigate fulfilment performance differences and improve operational reporting. |
| BQ04 | Which product categories, sizes and regions have the highest cancellation rates? | Set and kurta products, selected high-risk sizes and regional classifications including Himachal Pradesh, Mizoram and Kerala. XS (16.70%), S (15.17%) and M (14.86%) exceeded
the overall cancellation benchmark of 14.21%.
Size M recorded the greatest cancellation volume
(3,375 source records). | Prioritise product and regional operational investigation. |
| BQ05 | How do operational outcomes differ across shipping service levels? | Standard shipping exhibited a higher aggregate cancellation rate, but the relationship differed within Amazon fulfilment. Standard shipping recorded 71.28% confirmed deliveries
and 4.84% returns to seller, while expedited shipping
recorded 86.64% unconfirmed deliveries. Differences in
reporting practices limit direct performance comparisons. | Investigate shipping service performance while accounting for fulfilment composition. |

## 4. Priority Operational Segments

| Segment | Supporting Evidence | Preliminary Priority |
| --- | --- | --- |
| Merchant fulfilment | 17.54% full order cancellation rate | High |
| Set products | 7,337 cancelled records; 14.59% cancellation rate | High |
| Kurta products | 7,255 cancelled records; 14.55% cancellation rate | High |
| Kerala | 1,175 cancelled records; 17.84% cancellation rate | High |
| Product-size combinations | Set (M): 1,408 cancellations (15.06%); Kurta (M): 1,328 cancellations (15.51%); Set (XS): 954 cancellations (17.33%) | High |
| High-risk SKUs | JNE3608-KR-L recorded a cancellation rate of 59.38% across 32 eligible records. SKU rankings changed across alternative volume thresholds. | Medium – further investigation required |

## 5. Additional Analytical Findings

| Analytical Investigation | Finding |
| --- | --- |
| SKU Pareto analysis | 1,808 SKUs, representing 25.13% of all SKUs, accounted for at least 80% of cancellations, indicating substantial cancellation concentration. |
| Product category-size interaction | Set (M), Kurta (M) and Kurta (L) recorded substantial cancellation volumes, while Set (XS) and Kurta (XS) exhibited elevated cancellation rates of 17.33% and 16.90%, respectively. |
| Regional fulfilment interaction | Merchant fulfilment recorded higher cancellation rates across most comparable regions. The largest differences occurred in Tripura (12.98 percentage points), Andaman & Nicobar (9.29 percentage points) and Puducherry (7.35 percentage points). Exceptions included Manipur and Arunachal Pradesh. |
| Temporal performance | April-to-May order volume decreased by 14.47%, while the full cancellation rate decreased by 0.68 percentage points. Daily cancellation rates peaked at 17.31% on 15 April 2022. |
| SKU threshold sensitivity | Increasing the minimum-volume threshold from 30 to 200 records reduced eligible SKUs from 1,088 to 48 and cancellation coverage from 63.14% to 12.77%. The highest-ranked SKU changed across all four thresholds, indicating ranking sensitivity. |

## 6. Analytical Limitations

- Operational reporting practices differ across fulfilment methods.
- Shipped statuses do not necessarily indicate confirmed delivery.
- Recorded return-to-seller statuses do not necessarily represent conventional customer returns.
- Financially eligible records represent only 58.73% of cancelled source records.
- Recorded cancelled monetary values are not confirmed financial losses.
- March and June have incomplete reporting coverage.
- Low-volume segments may produce unstable cancellation rates.
- Geographical source labels may contain residual classification limitations.
- Observed associations do not establish causation.
- Individual cancellation reasons are not available.

## 7. Preliminary Business Recommendations

| ID | Recommendation | Supporting Evidence | Proposed Stakeholder |
| --- | --- | --- | --- |
| R01 | Investigate operational processes associated with merchant fulfilment cancellations. | Higher observed order cancellation rate. | Operations manager |
| R02 | Prioritise set and kurta products for targeted cancellation investigation. | Approximately 79.60% of cancelled source records. | Product manager |
| R03 | Investigate elevated cancellation performance in high-volume regional segments, including Kerala. | Elevated cancellation rate and substantial cancellation volume. | Regional sales manager |
| R04 | Improve monetary information completeness for cancelled records. | Financial eligibility coverage of 58.73%. | Finance manager |
| R05 | Standardise operational outcome reporting across fulfilment methods. | Substantial differences in confirmed and unresolved outcome reporting. | Logistics manager |
| R06 | Evaluate shipping service performance within comparable fulfilment populations. | Differences between aggregate and fulfilment-specific cancellation rates. | Logistics manager |

## 8. Conclusion

The exploratory analysis established preliminary
operational improvement priorities and identified
relationships requiring further analytical investigation.

These findings will be evaluated through subsequent
SQL-based analysis and statistical testing before
final business recommendations are developed.