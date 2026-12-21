-- הרצה חד-פעמית ב-Supabase > SQL Editor (בטוח להרצה חוזרת)
create table if not exists public.contacts (
  agent_name text primary key check (char_length(agent_name) between 1 and 260),
  email text not null default '' check (char_length(email) <= 120),
  phone text not null default '' check (char_length(phone) <= 20 and phone ~ '^[0-9+() .-]*$'),
  updated_by text not null default '',
  updated_at timestamptz not null default now()
);
create table if not exists public.visits (
  agent_key text primary key check (char_length(agent_key) between 1 and 260),
  visited_at timestamptz not null default now(),
  visited_by text not null default ''
);
create table if not exists public.reports (
  id uuid primary key default gen_random_uuid(),
  month_label text not null check (char_length(month_label) <= 60),
  created_at timestamptz not null default now(),
  created_by text not null default '',
  data jsonb not null
);
alter table public.contacts enable row level security;
alter table public.visits enable row level security;
alter table public.reports enable row level security;
grant select, insert, update, delete on public.contacts, public.visits, public.reports to authenticated;
drop policy if exists "contacts all" on public.contacts;
create policy "contacts all" on public.contacts for all to authenticated using (true) with check (true);
drop policy if exists "visits all" on public.visits;
create policy "visits all" on public.visits for all to authenticated using (true) with check (true);
drop policy if exists "reports all" on public.reports;
create policy "reports all" on public.reports for all to authenticated using (true) with check (true);

create table if not exists public.agent_edits (
  agent_key text primary key check (char_length(agent_key) between 1 and 260),
  name text not null check (char_length(name) between 1 and 120),
  city text not null default '' check (char_length(city) <= 60),
  removed boolean not null default false,
  updated_at timestamptz not null default now()
);
alter table public.agent_edits enable row level security;
grant select, insert, update, delete on public.agent_edits to authenticated;
drop policy if exists "agent_edits all" on public.agent_edits;
create policy "agent_edits all" on public.agent_edits for all to authenticated using (true) with check (true);

alter table public.agent_edits add column if not exists lat double precision, add column if not exists lon double precision;

alter table public.agent_edits add column if not exists geo jsonb;
