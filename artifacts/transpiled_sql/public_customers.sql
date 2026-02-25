-- Object     : public.customers
-- Type       : TABLE
-- Class      : AUTO_CONVERT
-- Difficulty : 4/10
-- Rules      : remove_diststyle, remove_encode, varchar_to_string, append_using_delta
-- Warnings   : 0
-- SHA-256    : d759391525e66dd1343bd6c1faf3bd4070946c6c9b0235fbedeb71be240e246d
-- Generated  : 2026-02-25T14:05:31.698391
-- ---

CREATE TABLE public.customers (
 customer_id INTEGER NOT NULL ,
 first_name STRING NOT NULL ,
 last_name STRING NOT NULL ,
 email STRING NOT NULL ,
 phone STRING ,
 created_at TIMESTAMP NOT NULL ,
 updated_at TIMESTAMP ,
 is_active BOOLEAN NOT NULL ,
 lifetime_value DECIMAL(12,2) ,
 segment_code STRING 
) 
USING DELTA;