-- ================================================
-- 01_schema.sql
-- Skema database untuk project Data Analyst (E-commerce)
-- ================================================

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id     INTEGER PRIMARY KEY,
    name            VARCHAR(100),
    city            VARCHAR(50),
    email           VARCHAR(100),
    registered_at   TIMESTAMP
);

CREATE TABLE products (
    product_id      INTEGER PRIMARY KEY,
    product_name    VARCHAR(100),
    category        VARCHAR(50),
    price           NUMERIC(10,2)
);

CREATE TABLE orders (
    order_id        INTEGER PRIMARY KEY,
    customer_id     INTEGER,   -- sengaja TANPA foreign key constraint dulu, biar ada orphan record buat latihan validasi
    order_date      TIMESTAMP,
    status          VARCHAR(20)
);

CREATE TABLE order_items (
    order_item_id       INTEGER PRIMARY KEY,
    order_id            INTEGER,
    product_id          INTEGER,
    quantity            INTEGER,
    price_at_purchase   NUMERIC(10,2)
);