# Relational Database Design

## E-Commerce Order Cancellations and Fulfilment Efficiency Analysis

## 1. Database Overview

| Attribute | Description |
| --- | --- |
| Database management system | SQLite |
| Database file | ecommerce_fulfilment.sqlite |
| Database location | data/processed/ |
| Source datasets | cleaned_orders.csv; cleaned_order_lines.csv |
| Number of analytical tables | 2 |
| Number of analytical views | 2 |
| Database creation script | sql/01_create_schema.sql |
| View creation script | sql/02_create_views.sql |
| Database field inventory | sql_schema_inventory.csv |

## 2. Database Design Objectives

- Preserve analytical granularity.
- Establish reliable relationships between orders and source records.
- Maintain business identifier integrity.
- Preserve missing financial information.
- Support reproducible business analysis.
- Enable analytical reconciliation across Python and SQL.

## 3. Table Structure

| Table | Analytical Granularity | Primary Key | Expected Records |
| --- | --- | --- | ---: |
| orders | Distinct order identifier | order_id | 120,378 |
| order_lines | Original source transaction record | source_row_id | 128,975 |

The database contains an analytical selection of fields from
the complete cleaned datasets.

## 4. Table Relationships

| Parent Table | Child Table | Relationship Field | Cardinality |
| --- | --- | --- | --- |
| orders | order_lines | order_id | One-to-many |

Every source transaction record references a distinct order
identifier in the parent table.

Multiple source records may legitimately belong to one order.

## 5. Data Type Conventions

| SQLite Type | Analytical Application |
| --- | --- |
| TEXT | Business identifiers, categorical classifications and ISO-formatted dates |
| INTEGER | Numerical counts and Boolean analytical flags |
| REAL | Recorded monetary amounts |
| NULL | Missing or unavailable information |

Boolean analytical flags are represented using 1 and 0.

Missing financial amounts are preserved as NULL and are
not automatically replaced with zero.

## 6. Analytical Views

| View | Granularity | Purpose |
| --- | --- | --- |
| v_order_outcomes | Distinct order | Consolidated cancellation and recorded operational outcome indicators |
| v_cancelled_lines | Cancelled source record | Financial exposure and cancellation analysis |

## 7. Database Integrity Controls

| Control | Purpose |
| --- | --- |
| Primary keys | Prevent duplicate table identifiers |
| Foreign keys | Enforce parent-child order relationships |
| CHECK constraints | Restrict invalid analytical flag values |
| Record reconciliation | Ensure imported records match cleaned datasets |
| Foreign key validation | Identify orphan source records |
| Database integrity checks | Identify database consistency problems |
| SQL and Python reconciliation | Verify analytical consistency across technologies |

## 8. Indexing Strategy

Indexes were established for order identifiers, order dates,
product category-size combinations, fulfilment-service
combinations, geographical classifications and cancellation
indicators to support analytical queries.

## 9. Financial Data Handling

Recorded monetary amounts are stored as REAL values.

Financial results are aggregated by currency and rounded
for reporting purposes. Financial reconciliation is
conducted using a monetary tolerance of 0.01.

Financial eligibility criteria are preserved from the
data cleaning stage.

## 10. Reproducibility and Version Control

The SQLite database is generated from the cleaned datasets
using the documented SQL schema and Python import process.

Database creation and analytical query scripts are retained
under version control.

The generated database and transaction-level datasets are
excluded from the public repository.

## 11. Design Limitations

- The database is designed for analytical rather than live transactional use.
- The relational structure contains selected analytical fields rather than the complete source schema.
- Operational reporting limitations remain unchanged after database import.
- Database structure does not establish causal relationships.
- No additional third-party data sources were introduced.