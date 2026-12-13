create table if not exists public.retail_suppliers(
 id uuid primary key default gen_random_uuid(),
 organization_id uuid not null references public.organizations(id) on delete cascade,
 name text not null check(length(btrim(name)) between 1 and 160),
 contact_name text, email text, phone text, address text, notes text,
 created_by uuid not null default auth.uid() references auth.users(id),
 created_at timestamptz not null default now()
);
create index if not exists retail_suppliers_org_idx on public.retail_suppliers(organization_id,name);
create table if not exists public.retail_purchase_orders(
 id uuid primary key default gen_random_uuid(),
 organization_id uuid not null references public.organizations(id) on delete cascade,
 location_id uuid not null references public.locations(id) on delete restrict,
 supplier_id uuid not null references public.retail_suppliers(id) on delete restrict,
 order_number text not null,
 status text not null default 'draft' check(status in ('draft','received','cancelled')),
 total_amount numeric(14,2) not null default 0 check(total_amount>=0),
 ordered_at timestamptz not null default now(),
 received_at timestamptz,
 created_by uuid not null default auth.uid() references auth.users(id),
 created_at timestamptz not null default now(),
 unique(organization_id,order_number)
);
create table if not exists public.retail_purchase_order_items(
 id uuid primary key default gen_random_uuid(),
 purchase_order_id uuid not null references public.retail_purchase_orders(id) on delete cascade,
 product_id uuid not null references public.products(id) on delete restrict,
 quantity numeric(14,3) not null check(quantity>0),
 unit_cost numeric(14,2) not null check(unit_cost>=0),
 line_total numeric(14,2) generated always as (quantity*unit_cost) stored
);
create index if not exists retail_purchase_orders_org_date_idx on public.retail_purchase_orders(organization_id,ordered_at desc);
alter table public.retail_suppliers enable row level security;
alter table public.retail_purchase_orders enable row level security;
alter table public.retail_purchase_order_items enable row level security;
drop policy if exists retail_suppliers_access on public.retail_suppliers;
create policy retail_suppliers_access on public.retail_suppliers for all to authenticated using(private.is_org_member(organization_id)) with check(private.has_org_role(organization_id,array['owner','admin','manager']::public.member_role[]) and created_by=(select auth.uid()));
drop policy if exists retail_purchase_orders_read on public.retail_purchase_orders;
create policy retail_purchase_orders_read on public.retail_purchase_orders for select to authenticated using(private.is_org_member(organization_id));
drop policy if exists retail_purchase_items_read on public.retail_purchase_order_items;
create policy retail_purchase_items_read on public.retail_purchase_order_items for select to authenticated using(exists(select 1 from public.retail_purchase_orders po where po.id=purchase_order_id and private.is_org_member(po.organization_id)));
grant select,insert,update,delete on public.retail_suppliers to authenticated;
grant select on public.retail_purchase_orders,public.retail_purchase_order_items to authenticated;

create or replace function public.create_retail_purchase_order(p_org uuid,p_location uuid,p_supplier uuid,p_items jsonb)
returns table(purchase_order_id uuid,total_amount numeric)
language plpgsql security definer set search_path=public,pg_temp
as $function$
declare v_po uuid;v_item jsonb;v_product uuid;v_qty numeric;v_cost numeric;v_total numeric:=0;v_number text;
begin
 if auth.uid() is null or not private.has_org_role(p_org,array['owner','admin','manager']::public.member_role[]) then raise exception 'Access denied'; end if;
 if not exists(select 1 from public.locations where id=p_location and organization_id=p_org) then raise exception 'Invalid location'; end if;
 if not exists(select 1 from public.retail_suppliers where id=p_supplier and organization_id=p_org) then raise exception 'Invalid supplier'; end if;
 if jsonb_typeof(p_items)<>'array' or jsonb_array_length(p_items)=0 or jsonb_array_length(p_items)>100 then raise exception 'Purchase order must contain 1 to 100 items'; end if;
 for v_item in select value from jsonb_array_elements(p_items) loop
  v_product:=(v_item->>'product_id')::uuid;v_qty:=(v_item->>'quantity')::numeric;
  select cost_price into v_cost from public.products where id=v_product and organization_id=p_org;
  if not found or v_qty<=0 then raise exception 'Invalid product or quantity'; end if;
  v_total:=v_total+(v_cost*v_qty);
 end loop;
 v_number:='PO-'||upper(substr(replace(gen_random_uuid()::text,'-',''),1,10));
 insert into public.retail_purchase_orders(organization_id,location_id,supplier_id,order_number,total_amount,created_by)
 values(p_org,p_location,p_supplier,v_number,v_total,auth.uid()) returning id into v_po;
 for v_item in select value from jsonb_array_elements(p_items) loop
  v_product:=(v_item->>'product_id')::uuid;v_qty:=(v_item->>'quantity')::numeric;
  select cost_price into v_cost from public.products where id=v_product and organization_id=p_org;
  insert into public.retail_purchase_order_items(purchase_order_id,product_id,quantity,unit_cost) values(v_po,v_product,v_qty,v_cost);
 end loop;
 return query select v_po,v_total;
end;$function$;
create or replace function public.receive_retail_purchase_order(p_purchase_order_id uuid)
returns void language plpgsql security definer set search_path=public,pg_temp
as $function$
declare v_po public.retail_purchase_orders%rowtype;v_item record;
begin
 if auth.uid() is null then raise exception 'Authentication required'; end if;
 select * into v_po from public.retail_purchase_orders where id=p_purchase_order_id for update;
 if not found or not private.has_org_role(v_po.organization_id,array['owner','admin','manager']::public.member_role[]) then raise exception 'Access denied'; end if;
 if v_po.status<>'draft' then raise exception 'Purchase order already processed'; end if;
 for v_item in select * from public.retail_purchase_order_items where purchase_order_id=p_purchase_order_id loop
  insert into public.inventory_movements(organization_id,location_id,product_id,quantity_change,reason,reference,created_by)
  values(v_po.organization_id,v_po.location_id,v_item.product_id,v_item.quantity,'Penerimaan purchase order',v_po.order_number,auth.uid());
 end loop;
 update public.retail_purchase_orders set status='received',received_at=now() where id=p_purchase_order_id;
end;$function$;
revoke all on function public.create_retail_purchase_order(uuid,uuid,uuid,jsonb) from public;
revoke all on function public.receive_retail_purchase_order(uuid) from public;
grant execute on function public.create_retail_purchase_order(uuid,uuid,uuid,jsonb) to authenticated;
grant execute on function public.receive_retail_purchase_order(uuid) to authenticated;