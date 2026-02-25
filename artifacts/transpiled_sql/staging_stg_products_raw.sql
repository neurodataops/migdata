-- Object     : staging.stg_products_raw
-- Type       : TABLE
-- Class      : AUTO_CONVERT
-- Difficulty : 4/10
-- Rules      : remove_diststyle, remove_encode, varchar_to_string, append_using_delta
-- Warnings   : 0
-- SHA-256    : 12d648640fbf37886eac16f8c392d06ee9de0f03c0f4fb1f922d125fe9c09230
-- Generated  : 2026-02-25T14:05:31.725698
-- ---

CREATE TABLE staging.stg_products_raw (
 row_id BIGINT NOT NULL ,
 raw_payload STRING ,
 source_system STRING ,
 ingested_at TIMESTAMP NOT NULL ,
 file_name STRING ,
 batch_id STRING ,
 is_processed BOOLEAN NOT NULL 
) 
USING DELTA;