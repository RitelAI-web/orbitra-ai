-- The sales journal constraint trigger is deferred until transaction commit.
-- It already posts both revenue and COGS after all sale_items have been inserted.
-- This immediate sale_items trigger ran before that deferred journal existed,
-- causing complete_retail_sale() to fail with "Sale journal was not created".
-- Remove the redundant immediate trigger; COGS remains posted exactly once by
-- private.post_retail_sale_journal() after the full sale transaction is assembled.
DROP TRIGGER IF EXISTS retail_sale_items_post_cost_ledger ON public.sale_items;
