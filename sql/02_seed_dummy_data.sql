-- ================================================
-- 02_seed_dummy_data.sql
-- Generate dummy data + sengaja disisipin data "kotor"
-- Jalankan SETELAH 01_schema.sql
-- Target: PostgreSQL (pakai generate_series & random)
-- ================================================

-- ================================
-- 1. CUSTOMERS (1000 baris)
-- kotoran: city NULL, casing nama tidak konsisten, ada duplicate row
-- ================================
INSERT INTO customers (customer_id, name, city, email, registered_at)
SELECT
    gs AS customer_id,
    CASE
        WHEN gs % 7 = 0 THEN lower('Customer_' || gs)      -- casing lowercase
        WHEN gs % 11 = 0 THEN upper('Customer_' || gs)     -- casing UPPERCASE
        ELSE 'Customer_' || gs                              -- casing normal
    END AS name,
    (ARRAY['Jakarta','Bandung','Surabaya','Bekasi','Depok', NULL])[floor(random()*6+1)] AS city,  -- NULL city
    'customer' || gs || '@mail.com' AS email,
    NOW() - (random() * interval '730 days') AS registered_at
FROM generate_series(1, 1000) AS gs;

-- sisipin duplicate row (persis sama, customer_id beda tapi datanya identik)
INSERT INTO customers (customer_id, name, city, email, registered_at)
SELECT 1001, name, city, email, registered_at FROM customers WHERE customer_id = 5;

INSERT INTO customers (customer_id, name, city, email, registered_at)
SELECT 1002, name, city, email, registered_at FROM customers WHERE customer_id = 20;


-- ================================
-- 2. PRODUCTS (100 baris)
-- kotoran: category inconsistent casing/typo, price 0 atau negatif
-- ================================
INSERT INTO products (product_id, product_name, category, price)
SELECT
    gs AS product_id,
    'Product_' || gs AS product_name,
    CASE (gs % 5)
        WHEN 0 THEN 'Electronics'
        WHEN 1 THEN 'electronic'        -- typo/inkonsisten
        WHEN 2 THEN 'FASHION'           -- casing beda
        WHEN 3 THEN 'Fashion'
        ELSE 'Groceries'
    END AS category,
    CASE
        WHEN gs % 13 = 0 THEN 0            -- price error jadi 0
        WHEN gs % 17 = 0 THEN -50000       -- price negatif (data error)
        ELSE round((random()*490000 + 10000)::numeric, 2)
    END AS price
FROM generate_series(1, 100) AS gs;


-- ================================
-- 3. ORDERS (2000 baris)
-- kotoran: status typo/inkonsisten, order_date ada yang NULL,
--          beberapa customer_id sengaja orphan (nggak ada di tabel customers)
-- ================================
INSERT INTO orders (order_id, customer_id, order_date, status)
SELECT
    gs AS order_id,
    CASE
        WHEN gs % 50 = 0 THEN 9999 + gs   -- customer_id orphan, sengaja nggak match ke customers
        ELSE floor(random()*1000 + 1)::int
    END AS customer_id,
    CASE
        WHEN gs % 40 = 0 THEN NULL         -- order_date NULL
        ELSE NOW() - (random() * interval '365 days')
    END AS order_date,
    CASE floor(random()*6)
        WHEN 0 THEN 'Completed'
        WHEN 1 THEN 'completed'
        WHEN 2 THEN 'Cancelled'
        WHEN 3 THEN 'cancled'      -- typo
        WHEN 4 THEN 'CANCELLED'
        ELSE 'Pending'
    END AS status
FROM generate_series(1, 2000) AS gs;


-- ================================
-- 4. ORDER_ITEMS (5000 baris)
-- kotoran: quantity 0/negatif, product_id/order_id orphan
-- ================================
INSERT INTO order_items (order_item_id, order_id, product_id, quantity, price_at_purchase)
SELECT
    gs AS order_item_id,
    CASE
        WHEN gs % 60 = 0 THEN 99999 + gs   -- order_id orphan
        ELSE floor(random()*2000 + 1)::int
    END AS order_id,
    CASE
        WHEN gs % 45 = 0 THEN 9999 + gs    -- product_id orphan
        ELSE floor(random()*100 + 1)::int
    END AS product_id,
    CASE
        WHEN gs % 30 = 0 THEN 0            -- quantity 0 (data error)
        WHEN gs % 35 = 0 THEN -2           -- quantity negatif (data error)
        ELSE floor(random()*5 + 1)::int
    END AS quantity,
    round((random()*490000 + 10000)::numeric, 2) AS price_at_purchase
FROM generate_series(1, 5000) AS gs;