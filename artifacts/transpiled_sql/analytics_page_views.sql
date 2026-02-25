-- Object     : analytics.page_views
-- Type       : TABLE
-- Class      : AUTO_CONVERT
-- Difficulty : 4/10
-- Rules      : remove_diststyle, remove_encode, varchar_to_string, append_using_delta
-- Warnings   : 0
-- SHA-256    : 16a31d70573fa097f1340f1ab11877fc382ea57f417330e77ec731c2c357da79
-- Generated  : 2026-02-25T14:05:31.710695
-- ---

CREATE TABLE analytics.page_views (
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