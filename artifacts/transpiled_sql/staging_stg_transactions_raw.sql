-- Object     : staging.stg_transactions_raw
-- Type       : TABLE
-- Class      : AUTO_CONVERT
-- Difficulty : 4/10
-- Rules      : remove_diststyle, remove_encode, varchar_to_string, append_using_delta
-- Warnings   : 0
-- SHA-256    : c567ca9094693ad97e93ff3989fa083fdcefb0a7501e5ca09e4893639d8fa12f
-- Generated  : 2026-02-25T14:05:31.727699
-- ---

CREATE TABLE staging.stg_transactions_raw (
 row_id BIGINT NOT NULL ,
 raw_payload STRING ,
 source_system STRING ,
 ingested_at TIMESTAMP NOT NULL ,
 file_name STRING ,
 batch_id STRING ,
 is_processed BOOLEAN NOT NULL 
) 
USING DELTA;