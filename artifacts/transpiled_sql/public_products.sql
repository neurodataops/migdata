-- Object     : public.products
-- Type       : TABLE
-- Class      : AUTO_CONVERT
-- Difficulty : 4/10
-- Rules      : remove_diststyle, remove_encode, varchar_to_string, append_using_delta
-- Warnings   : 0
-- SHA-256    : 4796fd2c35537d0fb585d464f7eec93a5a7bc8aae8e3d554677a79d8db467230
-- Generated  : 2026-02-25T14:05:31.705699
-- ---

CREATE TABLE public.products (
 product_id INTEGER NOT NULL ,
 product_name STRING NOT NULL ,
 category_id INTEGER NOT NULL ,
 sku STRING NOT NULL ,
 price DECIMAL(10,2) NOT NULL ,
 cost DECIMAL(10,2) ,
 weight_kg DECIMAL(6,2) ,
 is_active BOOLEAN NOT NULL ,
 created_at TIMESTAMP NOT NULL ,
 updated_at TIMESTAMP 
) 
USING DELTA;