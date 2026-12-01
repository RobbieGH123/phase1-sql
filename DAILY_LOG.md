# DAILY LOG

#### Normalisation Insight

1. 1st Norm Form makes individual values independently searchable and filterable, avoiding comma-seperated lists.
2. When all candidate keys are single-column keys, 2NF is automatically satisfied once 1NF is met

#### PostgreSQL Insight:

1. Psql meta-commands provide convenient ways to inspect DB structures and manage an interactive DB session

#### Implementation Evidence:

- Created 01*schema.sql, successfully built all five tables, \_twice*, and verified primary keys, foreign keys, data types and NULL rendering.

## Week 1 Day 2 - Constraints, Referential Integrity and Junction Tables

- **implemented** Refactored all 5 tables with explicit names for primary keys, foreign keys and constraints.

- **Tested** Seven adversarial tests covering constraint violations and DELETE behaviours

- **Documented** Recorded the reasoning behind the confgigured referential actions (DELETE, CASCADE, RESTRICT)

## Week 1 Day 3 - 3VL & Seeding NULLs

- **Implemented** 03_three_valued_logic_lab.sql to build T/F/U intuition & 04_seed_edge_cases.sql to populate my five tables with data, including NULL edge cases.

- **Tested** 3VL matrix to see which commands produce which values and understand how operators affect the output. CHECK versus WHERE asymmetry, the behaviour of COALESCE and NULLIF and introduced myself to missing relationships using LEFT JOIN.

- **Documented** CHECK accepts UNKNOWNs as it assumes innocent until proven guilty. _However_, WHERE conditionals only accept rows which evasluate to TRUE.
  A Check is not always enough and NOT NULL should be used when missing values are prohibited.

## Week 1 Day 4 - NULL Traps: NOT IN, NOT EXISTS...

- **Implemented** _05_null_and_not_exists_verification.sql_ to develop my understanding of NULL traps and safe NULL handling, using queries from existing 5 seeded tables.

- **Tested** The difference in behaviour between NOT IN and NOT EXISTS and the difference in behaviour between '<>' and 'IS DISTINCT FROM'.
  Also how ORDER BY outputs are structured by default and with NULLS LAST handling.

- **Documented** NOT IN drops all rows when compared to a single NULL value.
  NOT EXISTS checks whether the inner query returns any rows, comparisons against NULL produce UNKNOWN so those rows don't pass the inner WHERE condition.
  Additionally documented that by default, NULL values are placed before any non-NULL value, therefore NULLS LAST is necessary to push NULL values to the bottom.

## Week 1 Day 5 - Production Hardening & Blind Recall

- **Implemented:** Added explicit indexes on `orders.customer_id`, `order_items.product_id` and `payments.order_id`. Created a partial unique index on `payments.gateway_ref`, allowing multiple NULL values while enforcing uniqueness on non-NULL references.

- **Automated:** Created an executable `reset_and_verify.sh` runner using Bash error handling (`set -euo pipefail`) and PostgreSQL execution flags (`-X` and `ON_ERROR_STOP=1`). Successfully automated schema creation, edge-case seeding and SQL verification.

- **Tested:** Inspected the compiled schema using `pg_dump --schema-only` and verified foreign-key indexes and constraints using `\d+`. Completed the closed-book blind recall exercise, independently reproducing a three-table schema, referential actions and NULL-handling queries.
