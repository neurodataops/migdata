-- Object     : finance.invoices
-- Type       : TABLE
-- Class      : AUTO_CONVERT
-- Difficulty : 4/10
-- Rules      : remove_diststyle, remove_encode, varchar_to_string, append_using_delta
-- Warnings   : 0
-- SHA-256    : e24a62ae4f113224d23b00fc64dae50888d52e05e3e86cfc30296697fd0a8a6c
-- Generated  : 2026-02-25T14:05:31.731696
-- ---

CREATE TABLE finance.invoices (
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