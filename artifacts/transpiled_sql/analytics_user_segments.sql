-- Object     : analytics.user_segments
-- Type       : TABLE
-- Class      : AUTO_CONVERT
-- Difficulty : 4/10
-- Rules      : remove_diststyle, remove_encode, varchar_to_string, append_using_delta
-- Warnings   : 0
-- SHA-256    : 23834b381df595095f565862aaaed9d7c9173fb64fd078f436f032a57111cd4b
-- Generated  : 2026-02-25T14:05:31.713695
-- ---

CREATE TABLE analytics.user_segments (
 segment_id INTEGER NOT NULL ,
 segment_name STRING NOT NULL ,
 criteria_json STRING ,
 user_count INTEGER ,
 created_at TIMESTAMP NOT NULL ,
 updated_by STRING 
) 
USING DELTA;