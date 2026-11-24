DROP TABLE IF EXISTS
    payments,
    order_items,
    orders,
    products,
    customers
CASCADE;  -- Delete any dependent objects (foreign key constraints, views, indexes.

CREATE TABLE customers(
    customer_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_name TEXT,
    customer_email TEXT,
    customer_tier TEXT
);

CREATE TABLE products (
    product_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_name TEXT,
    unit_price NUMERIC(12, 2) --  Decimals, up to 12 digits.2 digits /
    -- higher decimal accuracy than FLOAT
);

CREATE TABLE orders (
    order_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id),
    order_date TIMESTAMPTZ NOT NULL
);

CREATE TABLE order_items(
    order_id BIGINT NOT NULL REFERENCES orders(order_id),
    product_id BIGINT NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price_at_purchase NUMERIC(12, 2) NOT NULL,
    PRIMARY KEY (order_id, product_id)
);

CREATE TABLE payments (
    payment_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id),
    payment_method TEXT NOT NULL,
    payment_amount NUMERIC(12, 2) NOT NULL
);