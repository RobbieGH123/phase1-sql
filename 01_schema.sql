DROP TABLE IF EXISTS
payments,
order_items,
orders,
products,
customers
-- Delete any dependent objects (foreign key constraints, views, indexes.
CASCADE;

CREATE TABLE customers (
    customer_id BIGINT GENERATED ALWAYS AS IDENTITY,
    customer_name TEXT NOT NULL,
    customer_email TEXT NOT NULL,
    customer_tier VARCHAR(12),
    phone TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_customers
    PRIMARY KEY (customer_id),

    CONSTRAINT uq_customer_email
    UNIQUE (customer_email),

    CONSTRAINT ck_customer_tier
    CHECK (customer_tier IN ('standard', 'vip', 'enterprise'))
);


CREATE TABLE products (
    product_id BIGINT GENERATED ALWAYS AS IDENTITY,
    sku TEXT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_pct NUMERIC(5, 2),
    discontinued_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_products
    PRIMARY KEY (product_id),

    CONSTRAINT uq_products_sku
    UNIQUE (sku),

    CONSTRAINT ck_products_unit_price_non_neg
    CHECK (unit_price >= 0),

    CONSTRAINT ck_products_discount_pct_range
    CHECK (discount_pct BETWEEN 0 AND 100)
);


CREATE TABLE orders (
    order_id BIGINT GENERATED ALWAYS AS IDENTITY,
    customer_id BIGINT NOT NULL,
    status TEXT NOT NULL,
    coupon_code TEXT,
    shipped_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_orders
    PRIMARY KEY (order_id),

    CONSTRAINT fk_orders_customer
    FOREIGN KEY (customer_id)
    REFERENCES customers (customer_id)
    ON DELETE RESTRICT,

    CONSTRAINT ck_order_status
    CHECK (status IN ('pending', 'paid', 'shipped', 'cancelled')),

    CONSTRAINT ck_order_shipped
    CHECK (status <> 'shipped' OR shipped_at IS NOT NULL)
);

CREATE TABLE order_items (
    order_item_id BIGINT GENERATED ALWAYS AS IDENTITY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INT NOT NULL,
    unit_price_at_purchase NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_order_items
    PRIMARY KEY (order_item_id),

    CONSTRAINT fk_order_items_order_id
    FOREIGN KEY (order_id)
    REFERENCES orders (order_id)
    ON DELETE CASCADE,

    CONSTRAINT fk_order_items_product_id
    FOREIGN KEY (product_id)
    REFERENCES products (product_id)
    ON DELETE RESTRICT,

    CONSTRAINT ck_order_items_qty_positive
    CHECK (quantity > 0),

    CONSTRAINT ck_order_items_unit_price_at_purchase_not_neg
    CHECK (unit_price_at_purchase >= 0),

    CONSTRAINT uq_order_items_order_product
    UNIQUE (order_id, product_id)
);

CREATE TABLE payments (
    payment_id BIGINT GENERATED ALWAYS AS IDENTITY,
    order_id BIGINT NOT NULL,
    amount NUMERIC(12, 2) NOT NULL,
    method TEXT NOT NULL,
    gateway_ref TEXT,
    refunded_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_payments
    PRIMARY KEY (payment_id),

    CONSTRAINT fk_payments_order
    FOREIGN KEY (order_id)
    REFERENCES orders (order_id)
    ON DELETE RESTRICT,

    CONSTRAINT ck_payments_amt_positive
    CHECK (amount > 0),

    CONSTRAINT ck_payments_method
    CHECK (method IN ('card', 'bank_transfer', 'wallet'))
);

CREATE INDEX idx_orders_customer_id
ON orders(customer_id);

CREATE INDEX idx_order_items_product_id
ON order_items(product_id);

CREATE INDEX idx_payments_order_id
ON payments(order_id);

CREATE UNIQUE INDEX uq_payments_gateway_ref_not_null
ON payments(gateway_ref)
WHERE gateway_ref IS NOT NULL;