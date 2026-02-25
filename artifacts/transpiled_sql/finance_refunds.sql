-- Object     : finance.refunds
-- Type       : TABLE
-- Class      : AUTO_CONVERT
-- Difficulty : 4/10
-- Rules      : remove_diststyle, remove_encode, varchar_to_string, append_using_delta
-- Warnings   : 0
-- SHA-256    : 5601995905b71ff6adf44b97a0291ead3239994a92e99185af1df85fd3199f9a
-- Generated  : 2026-02-25T14:05:31.736698
-- ---

CREATE TABLE finance.refunds (
 id INTEGER NOT NULL ,
 reference_number STRING NOT NULL ,
 amount DECIMAL(14,2) NOT NULL ,
 currency_code STRING NOT NULL ,
 transaction_date DATE NOT NULL ,
 status STRING NOT NULL ,
 customer_id INTEGER ,
 notes STRING ,
 created_at TIMESTAMP NOT NULL ,
 updated_at TIMESTAMP 
) 
USING DELTA;