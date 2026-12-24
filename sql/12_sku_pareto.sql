-- SKU performance and cancellation concentration

WITH sku_performance AS (

    SELECT
        sku,

        COUNT(*) AS Total_Records,

        COUNT(is_cancelled) AS Eligible_Records,

        SUM(
            CASE WHEN is_cancelled = 1
                 THEN 1 ELSE 0 END
        ) AS Cancelled_Records

    FROM order_lines

    GROUP BY sku
),

ranked_skus AS (

    SELECT
        *,

        ROW_NUMBER() OVER (
            ORDER BY Cancelled_Records DESC, sku ASC
        ) AS SKU_Rank,

        COUNT(*) OVER () AS Total_SKUs,

        SUM(Cancelled_Records) OVER ()
            AS Overall_Cancellations,

        SUM(Cancelled_Records) OVER (
            ORDER BY Cancelled_Records DESC, sku ASC
            ROWS BETWEEN UNBOUNDED PRECEDING
                     AND CURRENT ROW
        ) AS Cumulative_Cancellations

    FROM sku_performance
)

SELECT
    sku,
    Total_Records,
    Eligible_Records,
    Cancelled_Records,
    SKU_Rank,

    100.0 * Cancelled_Records
        / NULLIF(Eligible_Records, 0)
        AS Cancellation_Rate_Pct,

    100.0 * SKU_Rank
        / NULLIF(Total_SKUs, 0)
        AS Cumulative_SKU_Pct,

    100.0 * Cumulative_Cancellations
        / NULLIF(Overall_Cancellations, 0)
        AS Cumulative_Cancellation_Pct,

    CASE
        WHEN Eligible_Records >= 30 THEN 1
        ELSE 0
    END AS Ranking_Eligible

FROM ranked_skus

ORDER BY SKU_Rank;