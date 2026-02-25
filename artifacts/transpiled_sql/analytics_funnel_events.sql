-- Object     : analytics.funnel_events
-- Type       : TABLE
-- Class      : AUTO_CONVERT
-- Difficulty : 4/10
-- Rules      : remove_diststyle, remove_encode, varchar_to_string, append_using_delta
-- Warnings   : 0
-- SHA-256    : 39d83bccf5d03b4180a5f4f1241967fde9b49b64d05af57453a3c8fb6e389f71
-- Generated  : 2026-02-25T14:05:31.718701
-- ---

CREATE TABLE analytics.funnel_events (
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