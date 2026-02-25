-- Object     : public.order_items
-- Type       : TABLE
-- Class      : AUTO_CONVERT
-- Difficulty : 3/10
-- Rules      : remove_diststyle, remove_encode, append_using_delta
-- Warnings   : 0
-- SHA-256    : 5c89137358b64eed930461c9d51630218bb5259e67feae29c05cb3801d717ca4
-- Generated  : 2026-02-25T14:05:31.702693
-- ---

CREATE TABLE public.order_items (
 item_id INTEGER NOT NULL ,
 order_id INTEGER NOT NULL ,
 product_id INTEGER NOT NULL ,
 quantity INTEGER NOT NULL ,
 unit_price DECIMAL(10,2) NOT NULL ,
 discount_pct DECIMAL(5,2) ,
 line_total DECIMAL(12,2) NOT NULL ,
 created_at TIMESTAMP NOT NULL 
) 
USING DELTA;