-- E-Commerce Order Cancellations and Fulfilment Analysis
-- Relational database schema

CREATE TABLE orders (

    order_id TEXT NOT NULL PRIMARY KEY,

    order_date TEXT NOT NULL,

    line_count INTEGER NOT NULL
        CHECK (line_count >= 1),

    cancellation_status TEXT NOT NULL
        CHECK (
            cancellation_status IN (
                'fully_cancelled',
                'partially_cancelled',
                'not_currently_cancelled',
                'unknown'
            )
        ),

    fulfilment TEXT,
    ship_service_level TEXT,
    ship_state TEXT,

    complete_reporting_month_flag INTEGER
        CHECK (complete_reporting_month_flag IN (0, 1))
);


CREATE TABLE order_lines (

    source_row_id INTEGER PRIMARY KEY,

    order_id TEXT NOT NULL,

    date TEXT NOT NULL,

    sku TEXT,
    category TEXT,
    size TEXT,
    fulfilment TEXT,
    ship_service_level TEXT,
    ship_state_analysis TEXT,
    operational_outcome TEXT,

    is_cancelled INTEGER
        CHECK (is_cancelled IN (0, 1)),

    qty INTEGER,
    currency TEXT,
    amount REAL,

    financial_eligible_flag INTEGER
        CHECK (financial_eligible_flag IN (0, 1)),

    cancelled_financial_eligible_flag INTEGER
        CHECK (cancelled_financial_eligible_flag IN (0, 1)),

    is_confirmed_delivered INTEGER
        CHECK (is_confirmed_delivered IN (0, 1)),

    is_return_related INTEGER
        CHECK (is_return_related IN (0, 1)),

    is_unresolved_outcome INTEGER
        CHECK (is_unresolved_outcome IN (0, 1)),

    status_conflict_flag INTEGER
        CHECK (status_conflict_flag IN (0, 1)),

    potential_duplicate_flag INTEGER
        CHECK (potential_duplicate_flag IN (0, 1)),

    complete_reporting_month_flag INTEGER
        CHECK (complete_reporting_month_flag IN (0, 1)),

    FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
);


-- Analytical indexes

CREATE INDEX idx_order_lines_order_id
    ON order_lines(order_id);

CREATE INDEX idx_orders_order_date
    ON orders(order_date);

CREATE INDEX idx_order_lines_category_size
    ON order_lines(category, size);

CREATE INDEX idx_order_lines_fulfilment_service
    ON order_lines(fulfilment, ship_service_level);

CREATE INDEX idx_order_lines_region
    ON order_lines(ship_state_analysis);

CREATE INDEX idx_order_lines_cancelled
    ON order_lines(is_cancelled);