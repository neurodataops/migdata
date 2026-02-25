-- Object     : marketing.conversions
-- Type       : TABLE
-- Class      : AUTO_CONVERT
-- Difficulty : 4/10
-- Rules      : remove_diststyle, remove_encode, varchar_to_string, append_using_delta
-- Warnings   : 0
-- SHA-256    : c5960c49dc5d1ded9266717be61189d1cc0960ac6f35bb2c42d8292aeeda2e2f
-- Generated  : 2026-02-25T14:05:31.751697
-- ---

CREATE TABLE marketing.conversions (
 conversion_id BIGINT NOT NULL ,
 user_id INTEGER NOT NULL ,
 campaign_id INTEGER ,
 conversion_type STRING NOT NULL ,
 revenue DECIMAL(12,2) ,
 converted_at TIMESTAMP NOT NULL ,
 attribution_model STRING 
) 
USING DELTA;