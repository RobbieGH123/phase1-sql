BEGIN;

INSERT INTO products (sku, unit_price)
VALUES ('TEST-NEG-PRICE-001', -1.00);

ROLLBACK;

-- TEST 2: Reject zero quantity

BEGIN;

INSERT INTO order_items (
    order_id,
    product_id,
    quantity,
    unit_price_at_purchase
)
VALUES (
    (SELECT MAX(order_id) FROM orders),
    (
        SELECT product_id FROM products
        WHERE sku = 'DAY2-TEST-001'
    ),
    0,
    10.00
);

ROLLBACK;

-- TEST 3: Reject shipped order without timestamp

BEGIN;

INSERT INTO orders (
    customer_id,
    status,
    shipped_at
)
SELECT
    customer_id,
    'shipped',
    NULL
FROM customers
WHERE customer_email = 'day2@example.test';

ROLLBACK;

-- TEST 4: Reject duplicate product within the same order

BEGIN;

INSERT INTO order_items (
    order_id,
    product_id,
    quantity,
    unit_price_at_purchase
)
VALUES (
    (SELECT MIN(order_id) FROM orders),
    (
        SELECT product_id FROM products
        WHERE sku = 'DAY2-TEST-001'
    ),
    1,
    10.00
);

ROLLBACK;

-- TEST 5: Prevent deletion of customer with existing orders

BEGIN;

DELETE FROM customers
WHERE customer_email = 'day2@example.test';

ROLLBACK;

-- TEST 6: Deleting an order cascades to order_items

BEGIN;

DELETE FROM orders
WHERE
    order_id IN (
        SELECT oi.order_id
        FROM order_items oi
        WHERE NOT EXISTS (
            SELECT 1
            FROM payments p
            -- Ensure PostgreSQL doesn't throw an error
            WHERE p.order_id = oi.order_id
        )
    )
RETURNING order_id;

-- Verify that the associated order items were deleted
SELECT COUNT(*) AS remaining_order_items
FROM order_items;

ROLLBACK;

-- TEST 7: Prevent deleting an order with an associated payment

BEGIN;

DELETE FROM orders
WHERE order_id IN (
    SELECT order_id FROM payments
);

ROLLBACK;
