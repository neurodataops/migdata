-- Object     : analytics.ab_test_results
-- Type       : TABLE
-- Class      : AUTO_CONVERT
-- Difficulty : 4/10
-- Rules      : remove_diststyle, remove_encode, varchar_to_string, append_using_delta
-- Warnings   : 0
-- SHA-256    : 62ca0bd548472219922c02961dd73e0081d42fb1c9186fbec4edd3f5634fc9a9
-- Generated  : 2026-02-25T14:05:31.715696
-- ---

CREATE TABLE analytics.ab_test_results (
 test_id INTEGER NOT NULL ,
 test_name STRING NOT NULL ,
 variant STRING NOT NULL ,
 user_id INTEGER NOT NULL ,
 conversion BOOLEAN NOT NULL ,
 revenue DECIMAL(10,2) ,
 assigned_at TIMESTAMP NOT NULL ,
 converted_at TIMESTAMP 
) 
USING DELTA;