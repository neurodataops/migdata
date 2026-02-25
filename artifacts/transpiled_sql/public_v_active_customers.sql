-- Object     : public.v_active_customers
-- Type       : VIEW
-- Class      : AUTO_CONVERT
-- Difficulty : 1/10
-- Generated  : 2026-02-25T14:05:31.755697
-- ---

CREATE OR REPLACE VIEW public.v_active_customers AS
SELECT customer_id, first_name, last_name, email, lifetime_value,
 created_at, updated_at
FROM public.customers
WHERE is_active = TRUE;