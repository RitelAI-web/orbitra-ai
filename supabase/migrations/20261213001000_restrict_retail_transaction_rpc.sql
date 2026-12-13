revoke execute on function public.complete_retail_sale(uuid,uuid,jsonb,text) from public,anon;
revoke execute on function public.create_retail_purchase_order(uuid,uuid,uuid,jsonb) from public,anon;
revoke execute on function public.receive_retail_purchase_order(uuid) from public,anon;
grant execute on function public.complete_retail_sale(uuid,uuid,jsonb,text) to authenticated;
grant execute on function public.create_retail_purchase_order(uuid,uuid,uuid,jsonb) to authenticated;
grant execute on function public.receive_retail_purchase_order(uuid) to authenticated;