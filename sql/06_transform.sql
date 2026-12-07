BEGIN; 

INSERT INTO olist.category_translation
SELECT TRIM(product_category_name), TRIM(product_category_name_english)
FROM raw.category_translation;

INSERT INTO olist.geolocation
SELECT lpad(geolocation_zip_code_prefix,5, '0'),
	avg(geolocation_lat::numeric),
	avg(geolocation_lng::numeric),
	min(geolocation_city),
	min(geolocation_state)
FROM raw.geolocation
GROUP BY lpad(geolocation_zip_code_prefix, 5, '0');



INSERT INTO olist.customers
SELECT customer_id,customer_unique_id,
	lpad(customer_zip_code_prefix,5, '0'),
	customer_city, customer_state
FROM raw.customers;


INSERT INTO olist.sellers
SELECT seller_id, lpad(seller_zip_code_prefix,5, '0'),seller_city,seller_state
FROM raw.sellers;

INSERT INTO olist.products
SELECT product_id,
	NULLIF(product_category_name, ''),
	NULLIF(product_name_lenght, '')::numeric::int,
	NULLIF(product_description_lenght, '')::numeric::int,
	NULLIF(product_photos_qty, '')::numeric::int,
	NULLIF(product_weight_g, '')::numeric::int,
	NULLIF(product_length_cm, '')::numeric::int,
	NULLIF(product_height_cm, '')::numeric::int,
	NULLIF(product_width_cm, '')::numeric::int
FROM raw.products;


INSERT INTO olist.orders
SELECT order_id,customer_id,order_status,
	order_purchase_timestamp::timestamp,
	NULLIF(order_approved_at, '')::timestamp,
	NULLIF(order_delivered_carrier_date, '')::timestamp,
	NULLIF(order_delivered_customer_date, '')::timestamp,
	NULLIF(order_estimated_delivery_date, '')::timestamp
FROM raw.orders;



INSERT INTO olist.order_items
SELECT order_id,order_item_id::int,product_id, seller_id,
	shipping_limit_date::timestamp,price::numeric, freight_value::numeric
FROM raw.order_items;



INSERT INTO olist.order_payments
SELECT order_id,payment_sequential::int, payment_type,
	payment_installments::int,payment_value::numeric
FROM raw.order_payments;


INSERT INTO olist.order_reviews
SELECT DISTINCT ON (review_id,order_id)
	review_id, order_id,review_score::smallint,
	NULLIF(review_comment_title, ''), NULLIF(review_comment_message, ''),
	review_creation_date::timestamp, review_answer_timestamp::timestamp
FROM raw.order_reviews
ORDER BY review_id,order_id,review_answer_timestamp DESC;


COMMIT;
