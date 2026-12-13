-- Derive purchase and sale totals from server-side product prices.
-- The client-supplied amount is ignored for product transactions to prevent forged totals.

create or replace function public.apply_simulation_transaction(
  p_simulation_id uuid,
  p_transaction_type text,
  p_amount numeric,
  p_description text,
  p_quantity numeric default null,
  p_product_id uuid default null
)
returns table(cash_balance numeric, product_stock numeric)
language plpgsql
set search_path = public, pg_temp
as $function$
declare
  v_owner uuid;
  v_cash numeric;
  v_stock numeric := null;
  v_next_cash numeric;
  v_next_stock numeric;
  v_cost numeric;
  v_price numeric;
  v_amount numeric;
  v_kind public.simulation_tx_type;
begin
  if auth.uid() is null then
    raise exception 'Authentication required';
  end if;
  if p_transaction_type not in ('purchase','sale','expense') then
    raise exception 'Unsupported transaction type';
  end if;
  if p_transaction_type in ('purchase','sale') and
     (p_product_id is null or p_quantity is null or p_quantity <= 0) then
    raise exception 'Product and positive quantity are required';
  end if;
  if p_transaction_type = 'expense' and
     (p_amount is null or p_amount <= 0 or p_product_id is not null or p_quantity is not null) then
    raise exception 'Expense requires a positive amount and cannot reference a product';
  end if;

  select s.owner_id, s.cash_balance
    into v_owner, v_cash
  from public.simulations s
  where s.id = p_simulation_id
  for update;

  if not found or v_owner <> auth.uid() then
    raise exception 'Simulation not found or access denied';
  end if;

  v_next_cash := v_cash;

  if p_transaction_type in ('purchase','sale') then
    select p.stock, p.cost_price, p.selling_price
      into v_stock, v_cost, v_price
    from public.simulation_products p
    where p.id = p_product_id and p.simulation_id = p_simulation_id
    for update;

    if not found then
      raise exception 'Product not found';
    end if;

    v_amount := case
      when p_transaction_type = 'purchase' then v_cost * p_quantity
      else v_price * p_quantity
    end;
    if v_amount <= 0 then
      raise exception 'Calculated transaction amount must be greater than zero';
    end if;

    if p_transaction_type = 'purchase' then
      if v_amount > v_cash then
        raise exception 'Insufficient cash';
      end if;
      v_next_stock := v_stock + p_quantity;
      v_next_cash := v_cash - v_amount;
      v_kind := 'purchase'::public.simulation_tx_type;
    else
      if p_quantity > v_stock then
        raise exception 'Insufficient stock';
      end if;
      v_next_stock := v_stock - p_quantity;
      v_next_cash := v_cash + v_amount;
      v_kind := 'sale'::public.simulation_tx_type;
    end if;

    update public.simulation_products
      set stock = v_next_stock
      where id = p_product_id and simulation_id = p_simulation_id;
  else
    v_amount := p_amount;
    if v_amount > v_cash then
      raise exception 'Insufficient cash';
    end if;
    v_next_cash := v_cash - v_amount;
    v_kind := 'expense'::public.simulation_tx_type;
  end if;

  update public.simulations
    set cash_balance = v_next_cash, updated_at = now()
    where id = p_simulation_id and owner_id = auth.uid();

  insert into public.simulation_transactions
    (simulation_id, transaction_type, description, amount, quantity, product_id)
  values
    (p_simulation_id, v_kind, p_description, v_amount, p_quantity,
     case when p_transaction_type = 'expense' then null else p_product_id end);

  return query select v_next_cash, v_next_stock;
end;
$function$;
