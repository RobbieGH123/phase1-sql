INSERT INTO customers (customer_name, customer_email, customer_tier, phone)
VALUES
('James Carter', 'james@example.com', 'standard', '07700100001'),
('Olivia Bennett', 'olivia@example.com', 'vip', '07700100002'),
('Daniel Foster', 'daniel@example.com', 'enterprise', NULL),
('Sophie Wilson', 'sophie@example.com', 'standard', '07700100004'),
('Ethan Brooks', 'ethan@example.com', NULL, NULL),
('Amelia Clarke', 'amelia@example.com', 'vip', '07700100006'),
('Noah Richardson', 'noah@example.com', NULL, '07700100007'),
('Grace Mitchell', 'grace@example.com', 'standard', NULL);

INSERT INTO products (sku, unit_price, discount_pct, discontinued_at, created_at)
VALUES
    ('DEO-001', 3.49, 0.00, NULL, DEFAULT),
    ('BREAD-001', 1.80, 15.00, NULL, DEFAULT),
    ('EGGS-12', 2.75, NULL, NULL, DEFAULT),
    ('OAT-MILK-1L', 2.20, 0.00, NULL, DEFAULT),
    ('SHAMPOO-250', 4.99, NULL, NULL, DEFAULT),
    ('SOAP-3PK', 2.50, 15.00, NULL, DEFAULT),
    ('COFFEE-250', 5.49, 10.00, NULL, DEFAULT),
    ('LEGACY-TOOTHBRUSH', 1.25, NULL, '2025-09-30 12:00:00+00', '2025-01-15 10:00:00+00');

INSERT INTO orders (customer_id, status, coupon_code, shipped_at, created_at)
VALUES
    (1, 'paid',      'SAVE10', NULL, '2026-11-19 09:00:00+00'),
    (2, 'shipped',   'VIP20',  '2026-11-20 10:30:00+00', '2026-11-20 09:00:00+00'),
    (3, 'pending',   NULL,     NULL, '2026-11-20 11:00:00+00'),
    (4, 'cancelled', 'SAVE10', NULL, '2026-11-20 13:00:00+00'),
    (5, 'paid',      NULL,     NULL, '2026-11-21 09:00:00+00'),
    (6, 'shipped',   'VIP20',  '2026-11-21 14:15:00+00', '2026-11-21 13:00:00+00'),
    (7, 'pending',   'SAVE10', NULL, '2026-11-22 09:00:00+00'),
    (1, 'paid',      NULL,     NULL, '2025-09-20 10:00:00+00'),
    (2, 'pending',      'VIP20',  NULL, '2026-11-23 10:00:00+00'),
    (4, 'pending',   NULL,     NULL, '2026-11-24 10:00:00+00');

INSERT INTO order_items (
    order_id,
    product_id,
    quantity,
    unit_price_at_purchase
)
VALUES
    (1, 1, 2, 3.49),
    (1, 2, 1, 1.80),
    (1, 4, 1, 2.20),
    (2, 3, 1, 2.75),
    (2, 4, 2, 2.20),
    (3, 7, 1, 5.49),
    (4, 2, 1, 1.80),
    (5, 1, 1, 3.29),
    (6, 3, 2, 2.60),
    (6, 7, 1, 5.29),
    (7, 4, 1, 2.20),
    (8, 8, 1, 1.25),
    (9, 1, 1, 3.49),
    (9, 3, 1, 2.75),
    (10, 2, 2, 1.70);

    INSERT INTO payments (
    order_id,
    amount,
    method,
    gateway_ref,
    refunded_at,
    created_at
)
VALUES
    (1, 6.00, 'card', 'gw_1001a',
        NULL, '2026-11-19 09:05:00+00'),

    (1, 4.98, 'wallet', NULL,
        NULL, '2026-11-19 09:10:00+00'),

    (2, 7.15, 'card', 'gw_1002',
        NULL, '2026-11-20 09:15:00+00'),

    (3, 2.00, 'bank_transfer', 'bank_1003',
        NULL, '2026-11-20 11:15:00+00'),

    (4, 1.80, 'card', 'gw_1004',
        '2026-11-20 14:00:00+00',
        '2026-11-20 13:10:00+00'),

    (5, 3.29, 'wallet', NULL,
        NULL, '2026-11-21 09:05:00+00'),

    (6, 10.49, 'card', 'gw_1006',
        NULL, '2026-11-21 13:15:00+00'),

    (8, 1.25, 'bank_transfer', 'bank_1008',
        NULL, '2025-09-20 10:05:00+00');