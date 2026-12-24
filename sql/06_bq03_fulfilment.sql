-- BQ03: Distinct-order performance by fulfilment method

WITH grouped_outcomes AS (

    SELECT
        fulfilment,

        COUNT(*) AS Total_Orders,

        SUM(Any_Cancellation)
            AS Any_Cancellation,

        SUM(Recorded_Return_To_Seller)
            AS Recorded_Return_To_Seller,

        SUM(Return_In_Progress)
            AS Return_In_Progress,

        SUM(Other_Unsuccessful_Fulfilment)
            AS Other_Unsuccessful_Fulfilment,

        SUM(Any_Recorded_Unsuccessful_Outcome)
            AS Any_Recorded_Unsuccessful_Outcome

    FROM v_order_outcomes

    GROUP BY fulfilment
)

SELECT
    *,

    100.0 * Any_Cancellation
        / NULLIF(Total_Orders, 0)
        AS Any_Cancellation_Pct,

    100.0 * Recorded_Return_To_Seller
        / NULLIF(Total_Orders, 0)
        AS Recorded_Return_To_Seller_Pct,

    100.0 * Return_In_Progress
        / NULLIF(Total_Orders, 0)
        AS Return_In_Progress_Pct,

    100.0 * Other_Unsuccessful_Fulfilment
        / NULLIF(Total_Orders, 0)
        AS Other_Unsuccessful_Fulfilment_Pct,

    100.0 * Any_Recorded_Unsuccessful_Outcome
        / NULLIF(Total_Orders, 0)
        AS Any_Recorded_Unsuccessful_Outcome_Pct

FROM grouped_outcomes

ORDER BY fulfilment;