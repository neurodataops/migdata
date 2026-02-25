-- Object     : staging.stg_customers_raw
-- Type       : TABLE
-- Class      : AUTO_CONVERT
-- Difficulty : 4/10
-- Rules      : remove_diststyle, remove_encode, varchar_to_string, append_using_delta
-- Warnings   : 0
-- SHA-256    : 0d2c454eee58543ad71790cb6b975e29e2f442f130489627b4dcf70787250f88
-- Generated  : 2026-02-25T14:05:31.720700
-- ---

CREATE TABLE staging.stg_customers_raw (
 row_id BIGINT NOT NULL ,
 raw_payload STRING ,
 source_system STRING ,
 ingested_at TIMESTAMP NOT NULL ,
 file_name STRING ,
 batch_id STRING ,
 is_processed BOOLEAN NOT NULL 
) 
USING DELTA;