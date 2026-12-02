-- YAD MUN: one-time database setup for member registrations.
-- Run in the Supabase dashboard: SQL Editor > New query > paste > Run.

create table if not exists public.registrations (
  id            uuid primary key default gen_random_uuid(),
  name          text not null,
  phone         text not null,
  email         text not null,
  school        text not null,
  committee     text not null,
  registered_at timestamptz not null default now()
);

alter table public.registrations enable row level security;

-- The website writes through api/register.js using the anon key, and only
-- ever inserts. No select, update or delete policy exists, so the anon key
-- cannot read, change or remove stored registrations.
drop policy if exists "Allow anonymous inserts" on public.registrations;
create policy "Allow anonymous inserts"
  on public.registrations
  for insert
  to anon
  with check (true);
