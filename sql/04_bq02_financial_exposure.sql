-- BQ02: Recorded cancellation-related monetary exposure

WITH financial_coverage AS (

    SELECT
        COUNT(*) AS Cancelled_Records,

        SUM(
            CASE
                WHEN cancelled_financial_eligible_flag = 1
                THEN 1 ELSE 0
            END
        ) AS Financially_Eligible_Records

    FROM v_cancelled_lines
),

currency_amounts AS (

    SELECT
        currency,

        COUNT(*) AS Eligible_Records_In_Currency,

        ROUND(SUM(amount), 2)
            AS Recorded_Cancelled_Amount,

        AVG(amount)
            AS Average_Recorded_Cancelled_Amount

    FROM v_cancelled_lines

    WHERE cancelled_financial_eligible_flag = 1

    GROUP BY currency
)

SELECT
    a.currency,
    a.Eligible_Records_In_Currency,
    a.Recorded_Cancelled_Amount,
    a.Average_Recorded_Cancelled_Amount,

    f.Cancelled_Records,
    f.Financially_Eligible_Records,

    100.0 * f.Financially_Eligible_Records
        / NULLIF(f.Cancelled_Records, 0)
        AS Overall_Financial_Coverage_Pct

FROM currency_amounts AS a

CROSS JOIN financial_coverage AS f;