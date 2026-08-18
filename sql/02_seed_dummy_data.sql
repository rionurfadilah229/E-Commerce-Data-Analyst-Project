INSERT INTO customers (customer_id, name, city, email, registered_at)
SELECT
    gs AS customer_id,
    CASE
        WHEN gs % 7 = 0 THEN lower('Customer_' || gs)      
        WHEN gs % 11 = 0 THEN upper('Customer_' || gs)     
        ELSE 'Customer_' || gs                              
    END AS name,
    (ARRAY['Jakarta','Bandung','Surabaya','Bekasi','Depok', NULL])[floor(random()*6+1)] AS city,  
    'customer' || gs || '@mail.com' AS email,
    NOW() - (random() * interval '730 days') AS registered_at
FROM generate_series(1, 1000) AS gs;

INSERT INTO customers (customer_id, name, city, email, registered_at)
SELECT 1001, name, city, email, registered_at FROM customers WHERE customer_id = 5;

INSERT INTO customers (customer_id, name, city, email, registered_at)
SELECT 1002, name, city, email, registered_at FROM customers WHERE customer_id = 20;


INSERT INTO products (product_id, product_name, category, price)
SELECT
    gs AS product_id,
    'Product_' || gs AS product_name,
    CASE (gs % 5)
        WHEN 0 THEN 'Electronics'
        WHEN 1 THEN 'electronic'        
        WHEN 2 THEN 'FASHION'           
        WHEN 3 THEN 'Fashion'
        ELSE 'Groceries'
    END AS category,
    CASE
        WHEN gs % 13 = 0 THEN 0            
        WHEN gs % 17 = 0 THEN -50000       
        ELSE round((random()*490000 + 10000)::numeric, 2)
    END AS price
FROM generate_series(1, 100) AS gs;

INSERT INTO orders (order_id, customer_id, order_date, status)
SELECT
    gs AS order_id,
    CASE
        WHEN gs % 50 = 0 THEN 9999 + gs   
        ELSE floor(random()*1000 + 1)::int
    END AS customer_id,
    CASE
        WHEN gs % 40 = 0 THEN NULL         
        ELSE NOW() - (random() * interval '365 days')
    END AS order_date,
    CASE floor(random()*6)
        WHEN 0 THEN 'Completed'
        WHEN 1 THEN 'completed'
        WHEN 2 THEN 'Cancelled'
        WHEN 3 THEN 'cancled'   
        WHEN 4 THEN 'CANCELLED'
        ELSE 'Pending'
    END AS status
FROM generate_series(1, 2000) AS gs;

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, price_at_purchase)
SELECT
    gs AS order_item_id,
    CASE
        WHEN gs % 60 = 0 THEN 99999 + gs   
        ELSE floor(random()*2000 + 1)::int
    END AS order_id,
    CASE
        WHEN gs % 45 = 0 THEN 9999 + gs    
        ELSE floor(random()*100 + 1)::int
    END AS product_id,
    CASE
        WHEN gs % 30 = 0 THEN 0            
        WHEN gs % 35 = 0 THEN -2           
        ELSE floor(random()*5 + 1)::int
    END AS quantity,
    round((random()*490000 + 10000)::numeric, 2) AS price_at_purchase
FROM generate_series(1, 5000) AS gs;
