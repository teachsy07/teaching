create table if not exists public.investments (
  id uuid primary key default gen_random_uuid(),
  class_number integer not null check (class_number between 1 and 9),
  slot_number integer not null check (slot_number > 0),
  group_name text not null default '',
  members text not null default '',
  company text not null default '',
  buy_price text not null default '',
  sell_price text not null default '',
  quantity text not null default '',
  updated_at timestamptz not null default now(),
  unique (class_number, slot_number)
);

alter table public.investments enable row level security;

drop policy if exists "Anyone can read investments" on public.investments;
create policy "Anyone can read investments"
on public.investments for select
to anon
using (true);

drop policy if exists "Anyone can insert investments" on public.investments;
create policy "Anyone can insert investments"
on public.investments for insert
to anon
with check (true);

drop policy if exists "Anyone can update investments" on public.investments;
create policy "Anyone can update investments"
on public.investments for update
to anon
using (true)
with check (true);

drop policy if exists "Anyone can delete investments" on public.investments;
create policy "Anyone can delete investments"
on public.investments for delete
to anon
using (true);

alter publication supabase_realtime add table public.investments;
