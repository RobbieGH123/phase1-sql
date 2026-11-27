SELECT *
FROM customers
WHERE phone = NULL;
-- EXPECTED: 0 rows returned
-- OBSERVED: 0 rows returned

SELECT *
FROM customers
WHERE phone IS NULL;
-- EXPECTED: 3 rows returned
-- OBSERVED: 3 rows returned

SELECT *
FROM (
    VALUES
    ('SAVE10'),
    ('SPRING25'),
    ('NEWUSER')
) AS promos (promo_code)
WHERE promos.promo_code NOT IN (SELECT o.coupon_code FROM orders o);
-- EXPECTED: 0 Rows
-- OBSERVED: 0 Rows

SELECT *
FROM (
    VALUES
    ('SAVE10'),
    ('SPRING25'),
    ('NEWUSER')
) AS promos (promo_code)
WHERE NOT EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.coupon_code = promos.promo_code
);
-- EXPECTED: 2 Rows (NEWUSER and SPRING25)
-- OBSERVED: 2 Rows

SELECT *
FROM (
    VALUES
    ('gw_1001a'),
    ('gw_new'),
    ('bank_new')
) AS gw (gw_refs)
WHERE gw.gw_refs NOT IN (SELECT p.gateway_ref FROM payments p);
-- EXPECTED: 0 Rows
-- OBSERVED: 0 Rows

SELECT *
FROM (
    VALUES
    ('gw_1001a'),
    ('gw_new'),
    ('bank_new')
) AS gw (gw_refs)
WHERE NOT EXISTS (
    SELECT 1
    FROM payments p
    WHERE p.gateway_ref = gw.gw_refs
);
-- EXPECTED: 2 Rows (gw_new and bank_new)
-- OBSERVED: 2 Rows

SELECT
    product_id,
    sku
FROM products
WHERE NOT EXISTS (
    SELECT 1
    FROM order_items oi
    WHERE oi.product_id = products.product_id
);
-- EXPECTED: 2 Rows (5 Shampoo, 6 Soap)
-- OBSERVED: 2 Rows

SELECT
    customer_id,
    customer_name,
    customer_email
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
);
-- EXPECTED: 1 Row (8 | Grace Mitchell | grace@example.com)
-- OBSERVED: 1 Row

SELECT
    c.customer_id,
    c.customer_name,
    c.customer_email
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- EXPECTED: 1 Row (8 | Grace Mitchell | grace@example.com)
-- OBSERVED: 1 Row

-- Test both queries returned the exact same, run again, flipped, for true equality testing
SELECT c.customer_id
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL

EXCEPT

SELECT c.customer_id
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
);

SELECT
    customer_id,
    customer_name,
    customer_tier
FROM customers c
WHERE customer_tier <> 'vip';
-- EXPECTED: 4 Rows (Drops NULLs)
-- OBSERVED: 4

SELECT
    customer_id,
    customer_name,
    customer_tier
FROM customers c
WHERE customer_tier IS DISTINCT FROM 'vip';

-- EXPECTED: 6 (4 + 2) Rows (NULLs are distinct from vip)
-- OBSERVED: 6.

SELECT
    sku,
    unit_price,
    discount_pct,
    (unit_price * (1 - discount_pct / 100.0))::NUMERIC(12, 2) AS discounted,
    (unit_price * (1 - COALESCE(discount_pct, 0) / 100.0))::NUMERIC(12, 2)
        AS discounted_with_coalesce
FROM products;

-- EXPECTED: When discount_pct is not null, the two values should be the same.
--           When it is NULL, coalesce should set discount to 0 and d w/c should equal the unit price

-- OBSERVED: Where the discount percentage was null The discounted value was null but the discounted
--           with coalesce value equalled the original unit price

SELECT
    COUNT(*) AS row_count,
    COUNT(coupon_code) AS non_null_coupon_code_count,
    COUNT(DISTINCT coupon_code) AS unique_coupon_codes,
    COUNT(shipped_at) AS non_null_shipped_count
FROM orders;

-- EXPECTED:
-- row_count                  | 10
-- non_null_coupon_code_count | 6
-- unique_coupon_codes        | 2
-- non_null_shipped_count     | 2

-- OBSERVED:
-- row_count                  | 10
-- non_null_coupon_code_count | 6
-- unique_coupon_codes        | 2
-- non_null_shipped_count     | 2

SELECT
    AVG(discount_pct)::NUMERIC(12, 2) AS avg_discount,
    AVG(COALESCE(discount_pct, 0))::NUMERIC(12, 2) AS avg_discount_with_coalesce
FROM products;

-- EXPECTED:
-- avg_discount               | 8.00   (40 / 5)
-- avg_discount_with_coalesce | 5.00   (40 / 8)

-- OBSERVED:
-- avg_discount               | 8.00
-- avg_discount_with_coalesce | 5.00

SELECT
    order_id,
    shipped_at
FROM orders
ORDER BY shipped_at DESC;

-- EXPECTED: 8 NULL rows first then the other 2, ordered.
-- OBSERVED: 8 NULL rows first as NULLS are treated as infinite values

SELECT
    order_id,
    shipped_at
FROM orders
ORDER BY shipped_at DESC NULLS LAST;

-- EXPECTED: 2 Non-Nulls ordered, then 8 NULL rows.
-- OBSERVED: The 2 Non-NULL shipped at rows then the 8 rows with NULL values