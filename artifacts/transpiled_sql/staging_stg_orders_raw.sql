-- Object     : staging.stg_orders_raw
-- Type       : TABLE
-- Class      : AUTO_CONVERT
-- Difficulty : 4/10
-- Rules      : remove_diststyle, remove_encode, varchar_to_string, append_using_delta
-- Warnings   : 0
-- SHA-256    : e8de532fa1bf353f794933953231d14cd55c672c5f811a411487e8216e3705e4
-- Generated  : 2026-02-25T14:05:31.722700
-- ---

CREATE TABLE staging.stg_orders_raw (
 row_id BIGINT NOT NULL ,
 raw_payload STRING ,
 source_system STRING ,
 ingested_at TIMESTAMP NOT NULL ,
 file_name STRING ,
 batch_id STRING ,
 is_processed BOOLEAN NOT NULL 
) 
USING DELTA;