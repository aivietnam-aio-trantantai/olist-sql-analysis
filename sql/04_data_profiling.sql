SELECT 'customers.customer_id' AS cot, COUNT(*) - COUNT(DISTINCT customer_id) AS so_dong_trung
FROM raw.customers
UNION ALL SELECT 'orders.order_id', COUNT(*) - COUNT(DISTINCT order_id) 
FROM raw.orders
UNION ALL SELECT 'sellers.seller_id', COUNT(*) - COUNT(DISTINCT seller_id)
FROM raw.sellers
UNION ALL SELECT 'reviews.review_id', COUNT(*) - COUNT(DISTINCT review_id)
FROM raw.order_reviews
UNION ALL SELECT 'geolocation.zip_prefix', COUNT(*) - COUNT(DISTINCT geolocation_zip_code_prefix) 
FROM raw.geolocation
UNION ALL SELECT 'products.product_id', COUNT(*) - COUNT(DISTINCT product_id) 
FROM raw.products;


-- "sellers.seller_id"	0
-- "products.product_id"	0
-- "customers.customer_id"	0
-- "orders.order_id"	0
-- "reviews.review_id"	814
-- "geolocation.zip_prefix"	981148

-- có 814 dòng trùng đối với bảng reviews và 981148 dòng trùng đối với geolocation. 

SELECT COUNT(DISTINCT customer_id) AS so_customer_id, 
	   COUNT(DISTINCT customer_unique_id) AS so_khach_that
FROM raw.customers;

-- 99441	96096

SELECT * FROM raw.products

SELECT product_name_lenght, product_weight_g 
FROM raw.products
WHERE product_name_lenght IS NOT NULL 
LIMIT 3;
-- "40"	"225"
-- "44"	"1000"
-- "46"	"154"

-- Có doanh mục nào có trong products nhưng không có bản dịch ? 
SELECT DISTINCT p.product_category_name 
FROM raw.products p 
WHERE p.product_category_name IS NOT NULL 
	AND p.product_category_name NOT IN (
				SELECT product_category_name FROM raw.category_translation);
-- "portateis_cozinha_e_preparadores_de_alimentos"
-- "pc_gamer"

-- Độ dài mã bưu chính ? 
SELECT LENGTH(customer_zip_code_prefix) AS do_dai, COUNT(*)
FROM raw.customers
GROUP BY 1 ORDER BY 1;
	-- 5	99441


SELECT COUNT(*) AS so_dong_co_dau_cham
FROM raw.products
WHERE product_name_lenght LIKE '%.%'
   OR product_weight_g    LIKE '%.%';