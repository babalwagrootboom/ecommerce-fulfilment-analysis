-- Fulfilment and shipping service interaction

WITH combinations AS (

    SELECT
        f.fulfilment,
        s.ship_service_level

    FROM (
        SELECT DISTINCT fulfilment
        FROM order_lines
    ) AS f

    CROSS JOIN (
        SELECT DISTINCT ship_service_level
        FROM order_lines
    ) AS s
),

performance AS (

    SELECT
        fulfilment,
        ship_service_level,

        COUNT(*) AS Total_Records,
        COUNT(is_cancelled) AS Eligible_Records,

        SUM(
            CASE WHEN is_cancelled = 1
                 THEN 1 ELSE 0 END
        ) AS Cancelled_Records

    FROM order_lines

    GROUP BY
        fulfilment,
        ship_service_level
)

SELECT
    c.fulfilment,
    c.ship_service_level,

    COALESCE(p.Total_Records, 0) AS Total_Records,

    COALESCE(p.Eligible_Records, 0) AS Eligible_Records,

    COALESCE(p.Cancelled_Records, 0) AS Cancelled_Records,

    100.0 * p.Cancelled_Records
        / NULLIF(p.Eligible_Records, 0)
        AS Cancellation_Rate_Pct

FROM combinations AS c

LEFT JOIN performance AS p

    ON c.fulfilment = p.fulfilment
   AND c.ship_service_level = p.ship_service_level

ORDER BY
    c.fulfilment,
    c.ship_service_level;