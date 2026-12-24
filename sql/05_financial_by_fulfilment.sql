-- Financial coverage and exposure by fulfilment method

WITH coverage AS (

    SELECT
        fulfilment,

        COUNT(*) AS Cancelled_Records,

        SUM(
            CASE
                WHEN cancelled_financial_eligible_flag = 1
                THEN 1 ELSE 0
            END
        ) AS Financially_Eligible_Records

    FROM v_cancelled_lines

    GROUP BY fulfilment
),

financial_amounts AS (

    SELECT
        fulfilment,
        currency,

        COUNT(*) AS Eligible_Records_In_Currency,

        ROUND(SUM(amount), 2)
            AS Recorded_Cancelled_Amount

    FROM v_cancelled_lines

    WHERE cancelled_financial_eligible_flag = 1

    GROUP BY fulfilment, currency
)

SELECT
    c.fulfilment,
    a.currency,
    c.Cancelled_Records,
    c.Financially_Eligible_Records,
    a.Eligible_Records_In_Currency,
    a.Recorded_Cancelled_Amount,

    100.0 * c.Financially_Eligible_Records
        / NULLIF(c.Cancelled_Records, 0)
        AS Financial_Eligibility_Pct

FROM coverage AS c

LEFT JOIN financial_amounts AS a
    ON c.fulfilment = a.fulfilment

ORDER BY a.Recorded_Cancelled_Amount DESC;