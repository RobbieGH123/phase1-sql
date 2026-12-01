#!/usr/bin/env bash
set -euo pipefail

DB="week1_ledger"

psql -X -v ON_ERROR_STOP=1 -d "$DB" -f 01_schema.sql
psql -X -v ON_ERROR_STOP=1 -d "$DB" -f 04_seed_edge_cases.sql
psql -X -v ON_ERROR_STOP=1 -d "$DB" -f 05_null_and_not_exists_verification.sql

echo "WEEK 1 VERIFICATION PASSED"