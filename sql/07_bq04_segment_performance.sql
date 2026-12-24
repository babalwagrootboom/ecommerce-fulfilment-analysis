-- BQ04: Product category, size and regional performance

WITH segments AS (

    SELECT
        'category' AS Segment_Type,
        category AS Segment,

        COUNT(*) AS Total_Records,
        COUNT(is_cancelled) AS Eligible_Records,

        SUM(
            CASE WHEN is_cancelled = 1
                 THEN 1 ELSE 0 END
        ) AS Cancelled_Records

    FROM order_lines

    GROUP BY category

    UNION ALL

    SELECT
        'size',
        size,

        COUNT(*),
        COUNT(is_cancelled),

        SUM(
            CASE WHEN is_cancelled = 1
                 THEN 1 ELSE 0 END
        )

    FROM order_lines

    GROUP BY size

    UNION ALL

    SELECT
        'region',
        ship_state_analysis,

        COUNT(*),
        COUNT(is_cancelled),

        SUM(
            CASE WHEN is_cancelled = 1
                 THEN 1 ELSE 0 END
        )

    FROM order_lines

    GROUP BY ship_state_analysis
),

baseline AS (

    SELECT
        COUNT(is_cancelled) AS Overall_Eligible_Records,

        SUM(
            CASE WHEN is_cancelled = 1
                 THEN 1 ELSE 0 END
        ) AS Overall_Cancelled_Records

    FROM order_lines
),

metrics AS (

    SELECT
        s.*,

        100.0 * s.Cancelled_Records
            / NULLIF(s.Eligible_Records, 0)
            AS Cancellation_Rate_Pct,

        100.0 * s.Cancelled_Records
            / NULLIF(b.Overall_Cancelled_Records, 0)
            AS Cancellation_Contribution_Pct

    FROM segments AS s

    CROSS JOIN baseline AS b
),

ranked AS (

    SELECT
        Segment_Type,
        Segment,

        DENSE_RANK() OVER (
            PARTITION BY Segment_Type
            ORDER BY Cancellation_Rate_Pct DESC
        ) AS Rate_Rank

    FROM metrics

    WHERE Eligible_Records >= 30

      AND NOT (
          Segment_Type = 'region'
          AND Segment = 'unknown'
      )
)

SELECT
    m.*,

    CASE
        WHEN r.Rate_Rank IS NOT NULL THEN 1
        ELSE 0
    END AS Ranking_Eligible,

    r.Rate_Rank

FROM metrics AS m

LEFT JOIN ranked AS r

    ON m.Segment_Type = r.Segment_Type
   AND m.Segment = r.Segment

ORDER BY
    m.Segment_Type,
    Ranking_Eligible DESC,
    m.Cancellation_Rate_Pct DESC;