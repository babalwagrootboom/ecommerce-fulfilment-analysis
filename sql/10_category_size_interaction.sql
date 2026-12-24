-- Product category and size interaction

WITH grouped_performance AS (

    SELECT
        category,
        size,

        COUNT(*) AS Total_Records,
        COUNT(is_cancelled) AS Eligible_Records,

        SUM(
            CASE WHEN is_cancelled = 1
                 THEN 1 ELSE 0 END
        ) AS Cancelled_Records

    FROM order_lines

    GROUP BY category, size
),

baseline AS (

    SELECT
        100.0 * SUM(
            CASE WHEN is_cancelled = 1
                 THEN 1 ELSE 0 END
        ) / NULLIF(COUNT(is_cancelled), 0)
            AS Overall_Rate_Pct

    FROM order_lines
)

SELECT
    g.*,

    100.0 * g.Cancelled_Records
        / NULLIF(g.Eligible_Records, 0)
        AS Cancellation_Rate_Pct,

    CASE
        WHEN g.Eligible_Records >= 30
        THEN 1 ELSE 0
    END AS Ranking_Eligible,

    CASE

        WHEN g.Eligible_Records >= 30

         AND 100.0 * g.Cancelled_Records
             / NULLIF(g.Eligible_Records, 0)
             > b.Overall_Rate_Pct

        THEN 1 ELSE 0

    END AS Elevated_Rate_Flag

FROM grouped_performance AS g

CROSS JOIN baseline AS b

ORDER BY Cancelled_Records DESC;