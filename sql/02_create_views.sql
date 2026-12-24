-- Reusable analytical views

DROP VIEW IF EXISTS v_order_outcomes;
DROP VIEW IF EXISTS v_cancelled_lines;


CREATE VIEW v_order_outcomes AS

WITH line_outcomes AS (

    SELECT
        order_id,

        MAX(
            CASE WHEN is_cancelled = 1
                 THEN 1 ELSE 0 END
        ) AS Any_Cancellation,

        MAX(
            CASE WHEN operational_outcome = 'returned_to_seller'
                 THEN 1 ELSE 0 END
        ) AS Recorded_Return_To_Seller,

        MAX(
            CASE WHEN operational_outcome = 'return_in_progress'
                 THEN 1 ELSE 0 END
        ) AS Return_In_Progress,

        MAX(
            CASE WHEN operational_outcome = 'unsuccessful_fulfilment'
                 THEN 1 ELSE 0 END
        ) AS Other_Unsuccessful_Fulfilment,

        MAX(
            CASE
                WHEN is_cancelled = 1
                  OR operational_outcome IN (
                      'returned_to_seller',
                      'unsuccessful_fulfilment'
                  )
                THEN 1 ELSE 0
            END
        ) AS Any_Recorded_Unsuccessful_Outcome

    FROM order_lines
    GROUP BY order_id
)

SELECT
    o.order_id,
    o.order_date,
    o.fulfilment,
    o.ship_service_level,
    o.ship_state,
    o.cancellation_status,
    o.complete_reporting_month_flag,

    l.Any_Cancellation,
    l.Recorded_Return_To_Seller,
    l.Return_In_Progress,
    l.Other_Unsuccessful_Fulfilment,
    l.Any_Recorded_Unsuccessful_Outcome

FROM orders AS o

INNER JOIN line_outcomes AS l
    ON o.order_id = l.order_id;


CREATE VIEW v_cancelled_lines AS

SELECT
    source_row_id,
    order_id,
    date,
    sku,
    category,
    size,
    fulfilment,
    ship_service_level,
    ship_state_analysis,
    currency,
    amount,
    financial_eligible_flag,
    cancelled_financial_eligible_flag

FROM order_lines

WHERE is_cancelled = 1;