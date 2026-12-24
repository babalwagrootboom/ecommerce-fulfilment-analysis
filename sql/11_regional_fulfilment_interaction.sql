-- Compare fulfilment performance within geographical regions

WITH regional_performance AS (

    SELECT
        ship_state_analysis,
        fulfilment,

        COUNT(is_cancelled) AS Eligible_Records,

        SUM(
            CASE WHEN is_cancelled = 1
                 THEN 1 ELSE 0 END
        ) AS Cancelled_Records,

        100.0 * SUM(
            CASE WHEN is_cancelled = 1
                 THEN 1 ELSE 0 END
        ) / NULLIF(COUNT(is_cancelled), 0)
            AS Cancellation_Rate_Pct

    FROM order_lines

    WHERE ship_state_analysis <> 'unknown'

    GROUP BY
        ship_state_analysis,
        fulfilment

    HAVING COUNT(is_cancelled) >= 30
),

regional_comparison AS (

    SELECT
        ship_state_analysis,

        MAX(
            CASE WHEN fulfilment = 'amazon'
                 THEN Cancellation_Rate_Pct END
        ) AS Amazon_Rate_Pct,

        MAX(
            CASE WHEN fulfilment = 'merchant'
                 THEN Cancellation_Rate_Pct END
        ) AS Merchant_Rate_Pct,

        MAX(
            CASE WHEN fulfilment = 'amazon'
                 THEN Eligible_Records END
        ) AS Amazon_Eligible_Records,

        MAX(
            CASE WHEN fulfilment = 'merchant'
                 THEN Eligible_Records END
        ) AS Merchant_Eligible_Records,

        MAX(
            CASE WHEN fulfilment = 'merchant'
                 THEN Cancelled_Records END
        ) AS Merchant_Cancelled_Records

    FROM regional_performance

    GROUP BY ship_state_analysis
)

SELECT
    *,

    Merchant_Rate_Pct - Amazon_Rate_Pct
        AS Rate_Difference_PP,

    Merchant_Rate_Pct
        / NULLIF(Amazon_Rate_Pct, 0)
        AS Relative_Cancellation_Risk,

    Merchant_Cancelled_Records -
        (Merchant_Eligible_Records * Amazon_Rate_Pct / 100.0)
        AS Merchant_Benchmark_Gap_Records

FROM regional_comparison

WHERE Amazon_Rate_Pct IS NOT NULL
  AND Merchant_Rate_Pct IS NOT NULL

ORDER BY Rate_Difference_PP DESC;