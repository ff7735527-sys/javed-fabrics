-- Run this in Supabase SQL Editor.
create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  category text not null default 'Printed',
  description text default '',
  price numeric(10,2) not null default 0,
  sale_price numeric(10,2),
  images text[] not null default '{}',
  is_sale boolean not null default false,
  is_most_wanted boolean not null default false,
  is_new_arrival boolean not null default false,
  stock integer not null default 0,
  active boolean not null default true,
  created_at timestamptz not null default now()
);
create table if not exists public.orders (
  id uuid primary key default gen_random_uuid(),
  customer_name text not null,
  phone text not null,
  city text not null,
  address text not null,
  items jsonb not null,
  total numeric(10,2) not null,
  status text not null default 'New',
  created_at timestamptz not null default now()
);
create table if not exists public.admins (
  user_id uuid primary key references auth.users(id) on delete cascade
);
alter table public.products enable row level security;
alter table public.orders enable row level security;
alter table public.admins enable row level security;

-- Public can read active products. Only authenticated admins can change products.
create policy "Public read active products" on public.products for select using (active = true);
create policy "Admins read all products" on public.products for select to authenticated
using (exists(select 1 from public.admins where user_id = auth.uid()));
create policy "Admins insert products" on public.products for insert to authenticated
with check (exists(select 1 from public.admins where user_id = auth.uid()));
create policy "Admins update products" on public.products for update to authenticated
using (exists(select 1 from public.admins where user_id = auth.uid()))
with check (exists(select 1 from public.admins where user_id = auth.uid()));
create policy "Admins delete products" on public.products for delete to authenticated
using (exists(select 1 from public.admins where user_id = auth.uid()));

-- Public checkout can create orders; customers cannot read or alter orders.
create policy "Checkout creates orders" on public.orders for insert to anon, authenticated
with check (status = 'New');
create policy "Admins read orders" on public.orders for select to authenticated
using (exists(select 1 from public.admins where user_id = auth.uid()));
create policy "Admins update orders" on public.orders for update to authenticated
using (exists(select 1 from public.admins where user_id = auth.uid()))
with check (exists(select 1 from public.admins where user_id = auth.uid()));

-- IMPORTANT: after creating your first Supabase Auth user, insert their UUID:
-- insert into public.admins(user_id) values ('PASTE_AUTH_USER_UUID_HERE');
