-- Object     : finance.payments
-- Type       : TABLE
-- Class      : AUTO_CONVERT
-- Difficulty : 4/10
-- Rules      : remove_diststyle, remove_encode, varchar_to_string, append_using_delta
-- Warnings   : 0
-- SHA-256    : 176518bd0d0be6c07f660ce04c93caf92858c455bc096e32ad5a489f080b23b9
-- Generated  : 2026-02-25T14:05:31.733699
-- ---

CREATE TABLE finance.payments (
 payment_id INTEGER NOT NULL ,
 invoice_id INTEGER NOT NULL ,
 payment_method STRING NOT NULL ,
 amount DECIMAL(14,2) NOT NULL ,
 currency_code STRING NOT NULL ,
 payment_date DATE NOT NULL ,
 status STRING NOT NULL ,
 gateway_ref STRING ,
 created_at TIMESTAMP NOT NULL 
) 
USING DELTA;