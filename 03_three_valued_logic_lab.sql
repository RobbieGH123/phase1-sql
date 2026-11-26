-- DISPLAY NULL CLEARLY
\pset null '[NULL]'


-- THREE-VALUED LOGIC MATRIX

SELECT
    (NULL IS NULL) AS eq_null,
    (NULL IS NOT NULL) AS neq_null,
    (NULL IS NULL) AS is_null,
    (NULL IS NOT DISTINCT FROM NULL) AS not_distinct_null,
    (TRUE AND NULL) AS t_and_u,
    (FALSE AND NULL) AS f_and_u,
    (TRUE OR NULL) AS t_or_u,
    (FALSE OR NULL) AS f_or_u,
    (NOT NULL) AS not_u;


-- CHECK VS WHERE ASYMMETRY

DROP TABLE IF EXISTS check_where_lab;

CREATE TEMP TABLE check_where_lab (
    discount_pct NUMERIC(12, 2),
    CONSTRAINT ck_check_where_lab_nonnegative
    CHECK (discount_pct >= 0)
);


-- CHECK accepts UNKNOWN

INSERT INTO check_where_lab (discount_pct)
VALUES (NULL);


-- Confirm the NULL row exists

SELECT *
FROM check_where_lab;


-- WHERE discards UNKNOWN

SELECT *
FROM check_where_lab
WHERE discount_pct >= 0;


-- CHECK rejects FALSE
-- Previously tested manually:
-- INSERT INTO check_where_lab (discount_pct)
-- VALUES (-5);


-- COALESCE

-- Intentionally produces a type-resolution error:
-- SELECT COALESCE(NULL, 'abc', 123);

-- Explicitly convert all arguments to TEXT:

SELECT COALESCE(
    NULL::TEXT,
    'abc'::TEXT,
    123::TEXT
) AS first_non_null_text;


-- NULLIF

SELECT
    NULLIF(0, 0) AS equal_values,
    NULLIF(5, 0) AS unequal_values;


-- SAFE DIVISION

SELECT 100 / NULLIF(0, 0) AS safe_division;
