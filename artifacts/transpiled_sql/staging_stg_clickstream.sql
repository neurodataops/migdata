-- Object     : staging.stg_clickstream
-- Type       : TABLE
-- Class      : AUTO_CONVERT
-- Difficulty : 4/10
-- Rules      : remove_diststyle, remove_encode, varchar_to_string, append_using_delta
-- Warnings   : 0
-- SHA-256    : 377494aa05e61fe6fb109eb426e943c3f16b611caa748426bed3553e87be6a89
-- Generated  : 2026-02-25T14:05:31.729700
-- ---

CREATE TABLE staging.stg_clickstream (
 row_id BIGINT NOT NULL ,
 raw_payload STRING ,
 source_system STRING ,
 ingested_at TIMESTAMP NOT NULL ,
 file_name STRING ,
 batch_id STRING ,
 is_processed BOOLEAN NOT NULL 
) 
USING DELTA;