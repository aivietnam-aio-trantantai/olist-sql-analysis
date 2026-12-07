DROP SCHEMA IF EXISTS olist CASCADE;

CREATE SCHEMA olist; 

CREATE TABLE olist.category_translation(
	category_name 				VARCHAR(60) PRIMARY KEY, 
	category_name_en 			VARCHAR(60) NOT NULL
); 

CREATE TABLE olist.geolocation (
	zip_code_prefix 			varchar(5) PRIMARY KEY,
	lat							numeric(9,6),
	lng							numeric(9,6),
	city						text,
	state 						varchar(2)
);

CREATE TABLE olist.customers(
	customer_id  				VARCHAR(32) PRIMARY KEY, 
	customer_unique_id			VARCHAR(32) NOT NULL,
	zip_code_prefix 			VARCHAR(5), 
	city 						text, 
	state         				VARCHAR(2)
	
);

CREATE TABLE olist.sellers (
	seller_id varchar(32) PRIMARY KEY,
	zip_code_prefix varchar(5),
	city text,
	state varchar(2)
);
CREATE TABLE olist.products(
	product_id varchar(32) PRIMARY KEY,
	category_name varchar(60),
	name_length int,
	description_length int,
	photos_qty int,
	weight_g int,
	length_cm int,
	height_cm int,
	width_cm int
);
CREATE TABLE olist.orders (
	order_id varchar(32) PRIMARY KEY,
	customer_id varchar(32) NOT NULL,
	order_status varchar(20) NOT NULL,
	purchase_ts timestamp NOT NULL,
	approved_at timestamp,
	delivered_carrier_date timestamp,
	delivered_customer_date timestamp,
	estimated_delivery_date timestamp
);
CREATE TABLE olist.order_items(
	order_id varchar(32),
	order_item_id int,
	product_id varchar(32) NOT NULL,
	seller_id varchar(32) NOT NULL,
	shipping_limit_date timestamp,
	price numeric(10,2) NOT NULL CHECK (price>=0),
	freight_value numeric(10,2) CHECK (freight_value>=0),
	PRIMARY KEY (order_id, order_item_id)
);
CREATE TABLE olist.order_payments(
	order_id varchar(32),
	payment_sequential int,
	payment_type varchar(20),
	payment_installments int,
	payment_value numeric(10,2),
	PRIMARY KEY (order_id, payment_sequential)
);
CREATE TABLE olist.order_reviews(
	review_id varchar(32),
	order_id varchar(32),
	review_score smallint CHECK (review_score BETWEEN 1 AND 5),
	comment_title text,
	comment_message text,
	creation_date timestamp,
	answer_ts timestamp,
	PRIMARY KEY (review_id,order_id)
);