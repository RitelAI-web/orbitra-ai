create or replace function public.complete_retail_sale(
 p_organization_id uuid,
 p_location_id uuid,
 p_items jsonb,
 p_receipt_number text default null
)
returns table(sale_id uuid, total_amount numeric)
language plpgsql
security definer
set search_path to 'public', 'private', 'pg_temp'
as $function$
declare
 v_sale uuid;
 v_total numeric := 0;
 v_item record;
 v_price numeric;
 v_stock numeric;
 v_line numeric;
 v_name text;
begin
 if auth.uid() is null then raise exception 'Authentication required'; end if;
 if not private.has_org_role(p_organization_id,array['owner','admin','manager','staff']::public.member_role[]) then
   raise exception 'Access denied';
 end if;
 if not exists(select 1 from public.locations l where l.id=p_location_id and l.organization_id=p_organization_id) then
   raise exception 'Invalid store location';
 end if;
 if jsonb_typeof(p_items)<>'array' or jsonb_array_length(p_items)=0 or jsonb_array_length(p_items)>100 then
   raise exception 'Cart must contain 1 to 100 items';
 end if;
 if exists (
   select 1 from jsonb_array_elements(p_items) e
   where coalesce(e.value->>'product_id','') !~* '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$'
      or coalesce(e.value->>'quantity','') !~ '^([1-9][0-9]*)([.]0+)?$'
 ) then
   raise exception 'Each cart item requires a valid product and positive whole-unit quantity';
 end if;

 -- Aggregate duplicate product lines before stock validation to prevent overselling.
 for v_item in
   select (e.value->>'product_id')::uuid as product_id,
          sum((e.value->>'quantity')::numeric) as quantity
   from jsonb_array_elements(p_items) e
   group by (e.value->>'product_id')::uuid
   order by (e.value->>'product_id')::uuid
 loop
   select p.selling_price,p.name into v_price,v_name
   from public.products p
   where p.id=v_item.product_id and p.organization_id=p_organization_id
   for update;
   if not found then raise exception 'Product not found'; end if;
   select coalesce(sum(im.quantity_change),0) into v_stock
   from public.inventory_movements im
   where im.product_id=v_item.product_id and im.location_id=p_location_id
     and im.organization_id=p_organization_id;
   if v_stock < v_item.quantity then
     raise exception 'Insufficient stock for % (available %, requested %)',v_name,v_stock,v_item.quantity;
   end if;
   v_line := v_price * v_item.quantity;
   if v_line <= 0 then raise exception 'Calculated transaction amount must be greater than zero'; end if;
   v_total := v_total + v_line;
 end loop;

 insert into public.sales(organization_id,location_id,receipt_number,total_amount,created_by)
 values(p_organization_id,p_location_id,
   coalesce(nullif(p_receipt_number,''),'ORB-'||upper(substr(replace(gen_random_uuid()::text,'-',''),1,10))),
   v_total,auth.uid())
 returning id into v_sale;

 for v_item in
   select (e.value->>'product_id')::uuid as product_id,
          sum((e.value->>'quantity')::numeric) as quantity
   from jsonb_array_elements(p_items) e
   group by (e.value->>'product_id')::uuid
   order by (e.value->>'product_id')::uuid
 loop
   select p.selling_price,p.name into v_price,v_name
   from public.products p where p.id=v_item.product_id and p.organization_id=p_organization_id;
   v_line := v_price * v_item.quantity;
   insert into public.sale_items(sale_id,product_id,quantity,unit_price,line_total)
   values(v_sale,v_item.product_id,v_item.quantity,v_price,v_line);
   insert into public.inventory_movements(organization_id,location_id,product_id,quantity_change,reason,reference,created_by)
   values(p_organization_id,p_location_id,v_item.product_id,-v_item.quantity,'Penjualan POS',v_sale::text,auth.uid());
 end loop;
 return query select v_sale,v_total;
end;
$function$;

revoke all on function public.complete_retail_sale(uuid,uuid,jsonb,text) from public;
grant execute on function public.complete_retail_sale(uuid,uuid,jsonb,text) to authenticated;
