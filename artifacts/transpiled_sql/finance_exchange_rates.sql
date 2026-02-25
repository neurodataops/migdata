-- Object     : finance.exchange_rates
-- Type       : TABLE
-- Class      : AUTO_CONVERT
-- Difficulty : 4/10
-- Rules      : remove_diststyle, remove_encode, varchar_to_string, append_using_delta
-- Warnings   : 0
-- SHA-256    : 7204bb29214240d072fc3dc8ba066afa4234ec8adb005bb4d16b8a09e5f7b69e
-- Generated  : 2026-02-25T14:05:31.741694
-- ---

CREATE TABLE finance.exchange_rates (
 id INTEGER NOT NULL ,
 code STRING NOT NULL ,
 name STRING NOT NULL ,
 description STRING ,
 is_active BOOLEAN NOT NULL ,
 sort_order INTEGER 
) 
USING DELTA;