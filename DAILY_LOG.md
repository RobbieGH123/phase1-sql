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
