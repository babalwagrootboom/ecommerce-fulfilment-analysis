-- Monthly order performance and comparable growth

WITH reporting_coverage AS (

    SELECT
        SUBSTR(date, 1, 7) AS year_month,

        COUNT(DISTINCT date) AS Observed_Days,

        CAST(
            STRFTIME(
                '%d',
                DATE(
                    SUBSTR(date, 1, 7) || '-01',
                    '+1 month',
                    '-1 day'
                )
            ) AS INTEGER
        ) AS Calendar_Days

    FROM order_lines

    GROUP BY SUBSTR(date, 1, 7)
),

monthly_orders AS (

    SELECT
        SUBSTR(order_date, 1, 7) AS year_month,

        COUNT(*) AS Total_Orders,

        SUM(
            CASE

                WHEN cancellation_status IN (
                    'fully_cancelled',
                    'partially_cancelled',
                    'not_currently_cancelled'
                )

                THEN 1 ELSE 0

            END
        ) AS Eligible_Orders,

        SUM(
            CASE
                WHEN cancellation_status = 'fully_cancelled'
                THEN 1 ELSE 0
            END
        ) AS Fully_Cancelled_Orders

    FROM orders

    GROUP BY SUBSTR(order_date, 1, 7)
),

monthly_metrics AS (

    SELECT
        m.*,

        c.Observed_Days,
        c.Calendar_Days,

        CASE
            WHEN c.Observed_Days = c.Calendar_Days
            THEN 1 ELSE 0
        END AS Complete_Month,

        100.0 * m.Fully_Cancelled_Orders
            / NULLIF(m.Eligible_Orders, 0)
            AS Full_Cancellation_Rate_Pct,

        1.0 * m.Total_Orders
            / NULLIF(c.Observed_Days, 0)
            AS Average_Daily_Orders

    FROM monthly_orders AS m

    LEFT JOIN reporting_coverage AS c
        ON m.year_month = c.year_month
),

previous_month AS (

    SELECT
        *,

        LAG(year_month) OVER (
            ORDER BY year_month
        ) AS Previous_Month,

        LAG(Total_Orders) OVER (
            ORDER BY year_month
        ) AS Previous_Orders,

        LAG(Full_Cancellation_Rate_Pct) OVER (
            ORDER BY year_month
        ) AS Previous_Cancellation_Rate,

        LAG(Complete_Month) OVER (
            ORDER BY year_month
        ) AS Previous_Complete_Month

    FROM monthly_metrics
)

SELECT
    year_month,
    Total_Orders,
    Eligible_Orders,
    Fully_Cancelled_Orders,
    Observed_Days,
    Calendar_Days,
    Complete_Month,
    Full_Cancellation_Rate_Pct,
    Average_Daily_Orders,

    CASE

        WHEN Complete_Month = 1
         AND Previous_Complete_Month = 1
         AND Previous_Month = STRFTIME(
             '%Y-%m',
             DATE(year_month || '-01', '-1 month')
         )

        THEN 100.0 * (Total_Orders - Previous_Orders)
             / NULLIF(Previous_Orders, 0)

    END AS MoM_Order_Growth_Pct,

    CASE

        WHEN Complete_Month = 1
         AND Previous_Complete_Month = 1
         AND Previous_Month = STRFTIME(
             '%Y-%m',
             DATE(year_month || '-01', '-1 month')
         )

        THEN Full_Cancellation_Rate_Pct
             - Previous_Cancellation_Rate

    END AS MoM_Full_Cancellation_Rate_Change_PP

FROM previous_month

ORDER BY year_month;