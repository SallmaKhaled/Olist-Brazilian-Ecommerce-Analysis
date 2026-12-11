create schema Olis;

-- 1. Customers
CREATE TABLE IF NOT EXISTS olis.olist_customers (
    customer_id VARCHAR(64) PRIMARY KEY,
    customer_unique_id VARCHAR(64),
    customer_zip_code_prefix VARCHAR(16),
    customer_city VARCHAR(120),
    customer_state VARCHAR(8)
);

-- 2. Geolocation
CREATE TABLE IF NOT EXISTS olis.olist_geolocation (
    geolocation_zip_code_prefix VARCHAR(16),
    geolocation_lat DOUBLE PRECISION,
    geolocation_lng DOUBLE PRECISION,
    geolocation_city VARCHAR(120),
    geolocation_state VARCHAR(8)
);

-- 3. Orders
CREATE TABLE IF NOT EXISTS olis.orders (
    order_id VARCHAR(64) PRIMARY KEY,
    customer_id VARCHAR(64),
    order_status VARCHAR(32),
    order_purchase_timestamp TIMESTAMP,
    order_approved_at TIMESTAMP,
    order_delivered_carrier_date TIMESTAMP,
    order_delivered_customer_date TIMESTAMP,
    order_estimated_delivery_date TIMESTAMP
);

-- 4. Order Items
CREATE TABLE IF NOT EXISTS olis.order_items (
    order_id VARCHAR(64),
    order_item_id INTEGER,
    product_id VARCHAR(64),
    seller_id VARCHAR(64),
    shipping_limit_date TIMESTAMP,
    price NUMERIC(12, 2),
    freight_value NUMERIC(12, 2),
    PRIMARY KEY (order_id, order_item_id)
);

-- 5. Order Payments
CREATE TABLE IF NOT EXISTS olis.order_payments (
    order_id VARCHAR(64),
    payment_sequential INTEGER,
    payment_type VARCHAR(32),
    payment_installments INTEGER,
    payment_value NUMERIC(12, 2),
    PRIMARY KEY (order_id, payment_sequential)
);

-- 6. Order Reviews
CREATE TABLE IF NOT EXISTS olis.order_reviews (
    review_id VARCHAR(64),
    order_id VARCHAR(64),
    review_score INTEGER,
    review_comment_title TEXT,
    review_comment_message TEXT,
    review_creation_date TIMESTAMP,
    review_answer_timestamp TIMESTAMP
);

-- 7. Products
CREATE TABLE IF NOT EXISTS olis.products (
    product_id VARCHAR(64) PRIMARY KEY,
    product_category_name VARCHAR(120),
    product_name_lenght INTEGER,
    product_description_lenght INTEGER,
    product_photos_qty INTEGER,
    product_weight_g INTEGER,
    product_length_cm INTEGER,
    product_height_cm INTEGER,
    product_width_cm INTEGER
);

-- 8. Sellers
CREATE TABLE IF NOT EXISTS olis.sellers (
    seller_id VARCHAR(64) PRIMARY KEY,
    seller_zip_code_prefix VARCHAR(16),
    seller_city VARCHAR(120),
    seller_state VARCHAR(8)
);

-- 9. Product Category Name Translation
CREATE TABLE IF NOT EXISTS olis.product_category_name_translation (
    product_category_name VARCHAR(120) PRIMARY KEY,
    product_category_name_english VARCHAR(120)
);
---Load Data using Python --> Look the python File

-- Total Revenue, Freight & Order Volume
SELECT
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(oi.order_item_id) AS total_items_sold,
    ROUND(SUM(oi.price)::numeric, 2) AS total_item_revenue,
    ROUND(SUM(oi.freight_value)::numeric, 2) AS total_freight,
    ROUND(SUM(oi.price + oi.freight_value)::numeric, 2) AS gross_order_value,
    ROUND(AVG(oi.price)::numeric, 2) AS avg_item_price,
    ROUND(MIN(oi.price)::numeric, 2) AS min_item_price,
    ROUND(MAX(oi.price)::numeric, 2) AS max_item_price
FROM olis.orders o
JOIN olis.order_items oi
    ON o.order_id = oi.order_id;

-- Payment Method Aggregations
SELECT
    payment_type,
    COUNT(DISTINCT order_id) AS orders_count,
    ROUND(SUM(payment_value)::numeric, 2) AS total_payment_value,
    ROUND(AVG(payment_value)::numeric, 2) AS avg_payment_value,
    ROUND(AVG(payment_installments)::numeric, 2) AS avg_installments,
    MAX(payment_installments) AS max_installments
FROM olis.order_payments
GROUP BY payment_type
ORDER BY total_payment_value DESC;



-- Monthly Trend
SELECT
    DATE_TRUNC('month', o.order_purchase_timestamp)::date AS order_month,
    COUNT(DISTINCT o.order_id) AS orders_count,
    ROUND(SUM(oi.price)::numeric, 2) AS monthly_revenue,
    ROUND(SUM(oi.freight_value)::numeric, 2) AS monthly_freight,
    ROUND(AVG(oi.price)::numeric, 2) AS avg_item_price
FROM olis.orders o
JOIN olis.order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_purchase_timestamp IS NOT NULL
GROUP BY 1
ORDER BY 1;