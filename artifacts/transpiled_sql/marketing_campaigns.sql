-- Object     : marketing.campaigns
-- Type       : TABLE
-- Class      : AUTO_CONVERT
-- Difficulty : 4/10
-- Rules      : remove_diststyle, remove_encode, varchar_to_string, append_using_delta
-- Warnings   : 0
-- SHA-256    : 06a12755fa5bc31441bcebfb1e904c3807c67de66b2b9b98d3daf756104bf158
-- Generated  : 2026-02-25T14:05:31.744699
-- ---

CREATE TABLE marketing.campaigns (
 campaign_id INTEGER NOT NULL ,
 campaign_name STRING NOT NULL ,
 channel STRING NOT NULL ,
 start_date DATE NOT NULL ,
 end_date DATE ,
 budget DECIMAL(12,2) ,
 spend DECIMAL(12,2) ,
 status STRING NOT NULL ,
 created_by STRING ,
 created_at TIMESTAMP NOT NULL 
) 
USING DELTA;