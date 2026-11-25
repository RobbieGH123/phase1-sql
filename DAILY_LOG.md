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
