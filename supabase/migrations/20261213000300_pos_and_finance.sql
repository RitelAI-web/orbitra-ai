-- ORBITRA retail POS and finance foundation.
create table if not exists public.retail_expenses (
 id uuid primary key default gen_random_uuid(),
 organization_id uuid not null references public.organizations(id) on delete cascade,
 location_id uuid not null references public.locations(id) on delete restrict,
 category text not null,
 description text not null check(length(btrim(description)) between 1 and 500),
 amount numeric(14,2) not null check(amount > 0),
 spent_at timestamptz not null default now(),
 created_by uuid not null default auth.uid() references auth.users(id),
 created_at timestamptz not null default now()
);
create index if not exists retail_expenses_org_date_idx on public.retail_expenses(organization_id,spent_at desc);
alter table public.retail_expenses enable row level security;
drop policy if exists retail_expenses_read on public.retail_expenses;
create policy retail_expenses_read on public.retail_expenses for select to authenticated using(private.is_org_member(organization_id));
drop policy if exists retail_expenses_insert on public.retail_expenses;
create policy retail_expenses_insert on public.retail_expenses for insert to authenticated with check(private.has_org_role(organization_id,array['owner','admin','manager']::public.member_role[]) and created_by=(select auth.uid()));
grant select,insert on public.retail_expenses to authenticated;

create or replace function public.complete_retail_sale(
 p_organization_id uuid,
 p_location_id uuid,
 p_items jsonb,
 p_receipt_number text default null
) returns table(sale_id uuid,total_amount numeric)
language plpgsql
security definer
set search_path=public,pg_temp
as $function$
declare
 v_sale uuid;
 v_total numeric:=0;
 v_item jsonb;
 v_product uuid;
 v_qty numeric;
 v_price numeric;
 v_cost numeric;
 v_stock numeric;
 v_line numeric;
 v_name text;
begin
 if auth.uid() is null then raise exception 'Authentication required'; end if;
 if not private.has_org_role(p_organization_id,array['owner','admin','manager','staff']::public.member_role[]) then raise exception 'Access denied'; end if;
 if not exists(select 1 from public.locations l where l.id=p_location_id and l.organization_id=p_organization_id) then raise exception 'Invalid store location'; end if;
 if jsonb_typeof(p_items)<>'array' or jsonb_array_length(p_items)=0 or jsonb_array_length(p_items)>100 then raise exception 'Cart must contain 1 to 100 items'; end if;
 for v_item in select value from jsonb_array_elements(p_items) loop
   v_product:=(v_item->>'product_id')::uuid;
   v_qty:=(v_item->>'quantity')::numeric;
   if v_qty<=0 then raise exception 'Quantity must be positive'; end if;
   select p.selling_price,p.cost_price,p.name into v_price,v_cost,v_name from public.products p where p.id=v_product and p.organization_id=p_organization_id for update;
   if not found then raise exception 'Product not found'; end if;
   select coalesce(sum(im.quantity_change),0) into v_stock from public.inventory_movements im where im.product_id=v_product and im.location_id=p_location_id;
   if v_stock<v_qty then raise exception 'Insufficient stock for % (available %, requested %)',v_name,v_stock,v_qty; end if;
   v_total:=v_total+(v_price*v_qty);
 end loop;
 insert into public.sales(organization_id,location_id,receipt_number,total_amount,created_by)
 values(p_organization_id,p_location_id,coalesce(nullif(p_receipt_number,''),'ORB-'||upper(substr(replace(gen_random_uuid()::text,'-',''),1,10))),v_total,auth.uid())
 returning id into v_sale;
 for v_item in select value from jsonb_array_elements(p_items) loop
   v_product:=(v_item->>'product_id')::uuid;
   v_qty:=(v_item->>'quantity')::numeric;
   select p.selling_price,p.name into v_price,v_name from public.products p where p.id=v_product and p.organization_id=p_organization_id;
   v_line:=v_price*v_qty;
   insert into public.sale_items(sale_id,product_id,quantity,unit_price,line_total) values(v_sale,v_product,v_qty,v_price,v_line);
   insert into public.inventory_movements(organization_id,location_id,product_id,quantity_change,reason,reference,created_by)
   values(p_organization_id,p_location_id,v_product,-v_qty,'Penjualan POS',v_sale::text,auth.uid());
 end loop;
 return query select v_sale,v_total;
end;
$function$;
revoke all on function public.complete_retail_sale(uuid,uuid,jsonb,text) from public;
grant execute on function public.complete_retail_sale(uuid,uuid,jsonb,text) to authenticated;
