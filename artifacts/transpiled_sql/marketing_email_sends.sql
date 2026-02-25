-- Object     : marketing.email_sends
-- Type       : TABLE
-- Class      : AUTO_CONVERT
-- Difficulty : 4/10
-- Rules      : remove_diststyle, remove_encode, varchar_to_string, append_using_delta
-- Warnings   : 0
-- SHA-256    : c68ab5d8f558d6b9bc797c111865bbfdcabf85e051b1cc556068a73a7bac4cea
-- Generated  : 2026-02-25T14:05:31.747748
-- ---

CREATE TABLE marketing.email_sends (
 event_id BIGINT NOT NULL ,
 user_id INTEGER NOT NULL ,
 event_type STRING NOT NULL ,
 event_timestamp TIMESTAMP NOT NULL ,
 session_id STRING ,
 page_url STRING ,
 referrer_url STRING ,
 device_type STRING ,
 country_code STRING ,
 properties STRING 
) 
USING DELTA;