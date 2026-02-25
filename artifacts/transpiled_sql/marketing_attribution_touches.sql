-- Object     : marketing.attribution_touches
-- Type       : TABLE
-- Class      : AUTO_CONVERT
-- Difficulty : 4/10
-- Rules      : remove_diststyle, remove_encode, varchar_to_string, append_using_delta
-- Warnings   : 0
-- SHA-256    : ba9628b1521d877165eeae1497369e633a400db9132475f47fafeb7047588ad4
-- Generated  : 2026-02-25T14:05:31.753695
-- ---

CREATE TABLE marketing.attribution_touches (
 touch_id BIGINT NOT NULL ,
 user_id INTEGER NOT NULL ,
 campaign_id INTEGER NOT NULL ,
 channel STRING NOT NULL ,
 touch_timestamp TIMESTAMP NOT NULL ,
 touch_position INTEGER NOT NULL ,
 is_converting_touch BOOLEAN NOT NULL ,
 credit DECIMAL(5,4) 
) 
USING DELTA;