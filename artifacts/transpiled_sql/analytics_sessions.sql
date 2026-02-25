-- Object     : analytics.sessions
-- Type       : TABLE
-- Class      : AUTO_CONVERT
-- Difficulty : 4/10
-- Rules      : remove_diststyle, remove_encode, varchar_to_string, append_using_delta
-- Warnings   : 0
-- SHA-256    : 747d7574ccfa739ef25c4566b2fc9cd7ffd117d5831154d32e7634ba9c9db15c
-- Generated  : 2026-02-25T14:05:31.711701
-- ---

CREATE TABLE analytics.sessions (
 session_id STRING NOT NULL ,
 user_id INTEGER NOT NULL ,
 start_time TIMESTAMP NOT NULL ,
 end_time TIMESTAMP ,
 duration_seconds INTEGER ,
 page_count INTEGER ,
 device_type STRING ,
 browser STRING ,
 os STRING ,
 country_code STRING 
) 
USING DELTA;