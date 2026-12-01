# PostgreSQL Order Management Database

## Project Overview

This project models a simple order-management system using PostgreSQL 16.16.

The database uses five related tables to store customer, product, order, order-item and payment information, maintaining their relationships between customers and their purchases.

The project's objectives are to demonstrate relational database design, data integrity, NULL handling and automated verification, while creating a structured foundation for downstream analytics.

## Database Design

### Entity Relationship Diagram

```mermaid
erDiagram

    ORDERS {
        bigint order_id PK
        bigint customer_id FK
        string status
        string coupon_code
        timestamptz shipped_at
        timestamptz created_at
        }

    CUSTOMERS {
        bigint customer_id PK
        string customer_name
        string customer_email UK
        varchar customer_tier
        string phone

        timestamptz created_at
        }

    PRODUCTS {
        bigint product_id PK
        string sku UK
        decimal unit_price
        decimal discount_pct
        timestamptz discontinued_at
        timestamptz created_at
        }

    ORDER_ITEMS {
        bigint order_item_id PK
        bigint order_id FK
        bigint product_id FK
        int quantity
        decimal unit_price_at_purchase
        timestamptz created_at
        }

    PAYMENTS {
        bigint payment_id PK
        bigint order_id FK
        decimal amount
        string method
        string gateway_ref
        %% gateway_ref is unique when not NULL
        timestamptz refunded_at
        timestamptz created_at
        }

    CUSTOMERS ||--o{ ORDERS : places
    ORDERS ||--o{ ORDER_ITEMS: contains
    PRODUCTS ||--o{ ORDER_ITEMS: appears_in
    ORDERS ||--o{ PAYMENTS : has

```

### Table Descriptions:

- **orders** Represents individual orders placed within the system. It maintains order identity and significant order-specific data used for tracking the lifecycle of the order and downstream analytics. A foreign key (customer_id) enforces referential integrity between the orders table and the customer table, enforcing that an order cannot be entered if it does not belong to a matching existing customer.

- **customers** Represents individual customers who use the ordering system. It maintains identity and contact information. Each customer is identified by a customer_id PK while a UNIQUE constraint ensures that each customer has their own unique email address

- **products** Represents individual products used within the product catalogue. It maintains product identity and product-related data. Each product is identified by a primary key on product_id and a UNIQUE constraint on sku prevents duplicate stock-keeping references

- **order_items** Represents an aggregated line item within one order, rather than an individual physical unit. The table maintains identity for each aggregated line within each order and provides relational data such as 2 foreign keys (order_id and product_id) preventing entries whereby the values do not match an existing order_id and product_id, enforcing referential integrity, historical snapshot (e.g. unit_price_at_purchase) decoupling historical records from subsequent price or catalog changes on products.
  Additionally it enforces a unique constraint on (order_id, product_id) to prevent duplicate line items for the same product within an order and optimize lookups by order.

- **payments** Represents payments made and the order in which they were made to, an order can have multiple records. The table maintains its payment_id PK and functional identifying data such as its foreign key (order_id) and amount expressing how much was paid and where the charge came rooted from.
  It utilizes a partial unique index on gateway_reference enforces uniqueness for non-NULL references whilst allowing multiple NULL values as payment records often exist before the gateway reference gets assigned and prevent duplicate references across records.

## Constraints and Indexing

### Primary Keys and Unique Constraints

All five tables have primary keys to uniquely identify individual records.

Additional UNIQUE constraints enforce:

- Unique customer email addresses
- Unqiue product SKUs
- Unique combinations of order_id and product_id in order_items

### Foreign Keys and Referential Integrity

Foreign keys enforce relationships between the five tables:

- `orders.customer_id` references `customers.customer_id` with `ON DELETE RESTRICT`.
- `order_items.order_id` references `orders.order_id` with `ON DELETE CASCADE`.
- `order_items.product_id` references `products.product_id` with `ON DELETE RESTRICT`.
- `payments.order_id` references `orders.order_id` with `ON DELETE RESTRICT`.

These rules prevent invalid relationships and define what happens to dependent records when a referenced record is deleted.

### Data Validation

CHECK constraints enforce valid data at database level, including:

- Permitted customer tiers and order statuses.
- Positive payment amounts and order-item quantities.
- Non-negative product prices and purchase prices.
- Discount percentages between 0 and 100.
- A shipping timestamp for orders with shipped status.

### Indexing Strategy

PostgreSQL automatically creates supporting B-tree indexes for PRIMARY KEY and UNIQUE constraints, but does not automatically index referencing FOREIGN KEY columns.

Additional indexes were created to support searches involving:

- `orders.customer_id`
- `order_items.product_id`
- `payments.order_id`

The existing composite UNIQUE index on `(order_id, product_id)` also supports lookups using its leading `order_id` column.

A partial unique index on `payments.gateway_ref` enforces uniqueness only for non-NULL gateway references, allowing multiple payments without an assigned gateway reference.

## Technology Stack and Prerequisites

- **PostgreSQL 16.16:** Relational DB management system
- **SQL:** DB Schema creation, constraints, indexing, seed data and verification queries.
- **Bash:** Automation of DB reset and verification
- **psql:** PostgreSQL command-line client used to execute SQL scripts
- **pg_dump:** Used to inspect the compiled DB schema

## Project Structure

- `01_schema.sql`: Creates the five-table database schema, constraints and indexes.
- `04_seed_edge_cases.sql`: Populates the database with sample data and edge cases.
- `05_null_and_not_exists_verification.sql`: Tests NULL behaviour and three-valued logic.
- `reset_and_verify.sh`: Automates schema creation, data seeding and SQL verification.
- `README.md`: Project documentation.
- `DAILY_LOG.md`: Records session-based engineering progress and learning outcomes.

## Setup and Execution

### Prerequisites

PostgreSQL 16 and the `psql` command-line client must be installed and accessible.

### Database Setup

Create the database:

    createdb week1_ledger

Make verification script executable:

    chmod +x reset_and_verify.sh

Run automated verification:

    ./reset_and_verify.sh

The script will execute the schema, seed data and verify SQL files.
Successful execution concludes with:

    WEEK 1 VERIFICATION PASSED

The runner uses `psql -X` to ignore personal startup configuration and `ON_ERROR_STOP=1` to stop SQL execution after an error. Bash error handling prevents subsequent commands from running after a failed command.

# Key Learning Outcomes

#### PostgreSQL Three-Valued-Logic

- **NOT IN:** Can produce unexpected results when its subquery contains NULL, because comparisons involving NULL can evaluate to UNKNOWN and get dropped by the WHERE condition.

- **NOT EXISTS:** Checks whether a correlated subquery returns matching rows. NULL values that do not satisfy the inner comparison do not get counted as matches

- **IS DISTINCT FROM:** Provides NULL-aware comparison, treats NULL as a comparable value rather than producing UNKNOWN when comparing it with a non-NULL value

### Production Hardening

- Explicit indexing of FKs to support efficient lookups.
- Partial unique indexes to enforce conditional uniqueness.
- Automated DB rebuilding and verification with both Bash and PostrgreSQL error handling
