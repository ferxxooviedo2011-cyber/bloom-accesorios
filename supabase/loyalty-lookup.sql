-- BLOOM ACCESORIOS: consulta privada de tarjeta de fidelidad
-- Ejecutar una sola vez en Supabase > SQL Editor.
create or replace function public.lookup_loyalty_card(p_code uuid, p_phone text)
returns table(full_name text, stamps integer, completed_cycles integer)
language sql
security definer
set search_path = public
as $$
  select c.full_name, c.stamps, c.completed_cycles
  from public.loyalty_customers c
  where c.customer_code = p_code
    and regexp_replace(coalesce(c.phone,''), '\\D', '', 'g') =
        regexp_replace(coalesce(p_phone,''), '\\D', '', 'g')
  limit 1;
$$;

revoke all on function public.lookup_loyalty_card(uuid,text) from public;
grant execute on function public.lookup_loyalty_card(uuid,text) to anon, authenticated;
