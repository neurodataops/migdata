-- Object     : public.categories
-- Type       : TABLE
-- Class      : AUTO_CONVERT
-- Difficulty : 4/10
-- Rules      : remove_diststyle, remove_encode, varchar_to_string, append_using_delta
-- Warnings   : 0
-- SHA-256    : 77cdda34539d4001bd4dd4ea66ae3786f73326979a397ec9978089bfeace730e
-- Generated  : 2026-02-25T14:05:31.708692
-- ---

CREATE TABLE public.categories (
 id INTEGER NOT NULL ,
 code STRING NOT NULL ,
 name STRING NOT NULL ,
 description STRING ,
 is_active BOOLEAN NOT NULL ,
 sort_order INTEGER 
) 
USING DELTA;