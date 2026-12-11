create table if not exists public.loyalty_settings (
  id integer primary key default 1 check (id = 1),
  is_active boolean not null default false,
  updated_at timestamptz not null default now()
);
insert into public.loyalty_settings (id,is_active) values (1,false)
on conflict (id) do nothing;
alter table public.loyalty_settings enable row level security;
drop policy if exists "Public can read loyalty setting" on public.loyalty_settings;
create policy "Public can read loyalty setting" on public.loyalty_settings
for select to anon, authenticated using (true);
drop policy if exists "Admins manage loyalty setting" on public.loyalty_settings;
create policy "Admins manage loyalty setting" on public.loyalty_settings
for all to authenticated
using (exists (select 1 from public.admins a where a.user_id = auth.uid()))
with check (exists (select 1 from public.admins a where a.user_id = auth.uid()));
