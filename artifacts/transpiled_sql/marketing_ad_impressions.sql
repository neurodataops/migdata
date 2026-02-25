-- Object     : marketing.ad_impressions
-- Type       : TABLE
-- Class      : AUTO_CONVERT
-- Difficulty : 4/10
-- Rules      : remove_diststyle, remove_encode, varchar_to_string, append_using_delta
-- Warnings   : 0
-- SHA-256    : b95b8b39ab952ed3d45645d3d819db44413a1787169eb4dfdb60946aaec60096
-- Generated  : 2026-02-25T14:05:31.749696
-- ---

CREATE TABLE marketing.ad_impressions (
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