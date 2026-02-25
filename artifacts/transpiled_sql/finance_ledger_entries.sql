-- Object     : finance.ledger_entries
-- Type       : TABLE
-- Class      : AUTO_CONVERT
-- Difficulty : 4/10
-- Rules      : remove_diststyle, remove_encode, varchar_to_string, append_using_delta
-- Warnings   : 0
-- SHA-256    : 841ae7c38486e26ba52aed485ec5f393b8834c290aa26c172515ded9f5126d82
-- Generated  : 2026-02-25T14:05:31.739695
-- ---

CREATE TABLE finance.ledger_entries (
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