-- BQ01: Distinct-order operational outcome prevalence

WITH outcome_totals AS (

    SELECT
        COUNT(*) AS total_orders,

        SUM(Any_Cancellation) AS cancelled_orders,

        SUM(Recorded_Return_To_Seller) AS returned_orders,

        SUM(Return_In_Progress) AS return_in_progress_orders,

        SUM(Other_Unsuccessful_Fulfilment) AS other_unsuccessful_orders,

        SUM(Any_Recorded_Unsuccessful_Outcome) AS any_unsuccessful_orders

    FROM v_order_outcomes
)

SELECT
    'Any_Cancellation' AS Operational_Indicator,
    cancelled_orders AS Distinct_Orders,
    100.0 * cancelled_orders / NULLIF(total_orders, 0)
        AS Percentage

FROM outcome_totals

UNION ALL

SELECT
    'Recorded_Return_To_Seller',
    returned_orders,
    100.0 * returned_orders / NULLIF(total_orders, 0)

FROM outcome_totals

UNION ALL

SELECT
    'Return_In_Progress',
    return_in_progress_orders,
    100.0 * return_in_progress_orders / NULLIF(total_orders, 0)

FROM outcome_totals

UNION ALL

SELECT
    'Other_Unsuccessful_Fulfilment',
    other_unsuccessful_orders,
    100.0 * other_unsuccessful_orders / NULLIF(total_orders, 0)

FROM outcome_totals

UNION ALL

SELECT
    'Any_Recorded_Unsuccessful_Outcome',
    any_unsuccessful_orders,
    100.0 * any_unsuccessful_orders / NULLIF(total_orders, 0)

FROM outcome_totals;