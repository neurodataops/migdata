-- Object     : public.orders
-- Type       : TABLE
-- Class      : AUTO_CONVERT
-- Difficulty : 4/10
-- Rules      : remove_diststyle, remove_encode, varchar_to_string, append_using_delta
-- Warnings   : 0
-- SHA-256    : 17ac24e08f94f2c67f561ace717389e40942b8581308abd12867e099056db710
-- Generated  : 2026-02-25T14:05:31.700691
-- ---

CREATE TABLE public.orders (
 order_id INTEGER NOT NULL ,
 customer_id INTEGER NOT NULL ,
 order_date DATE NOT NULL ,
 status STRING NOT NULL ,
 total_amount DECIMAL(14,2) NOT NULL ,
 discount_amount DECIMAL(10,2) ,
 shipping_cost DECIMAL(8,2) ,
 currency_code STRING NOT NULL ,
 created_at TIMESTAMP NOT NULL ,
 warehouse_id INTEGER 
) 
USING DELTA;