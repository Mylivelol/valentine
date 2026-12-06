-- טבלת פרטי קשר לסוכנים. מריצים פעם אחת ב-Supabase: SQL Editor
create table if not exists public.contacts (
  agent_name text primary key check (char_length(agent_name) between 1 and 200),
  email text not null default '' check (
    char_length(email) <= 120 and
    (email = '' or email ~* '^[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+(\.[A-Za-z0-9-]+)*\.[A-Za-z]{2,}$')
  ),
  phone text not null default '' check (char_length(phone) <= 20 and phone ~ '^[0-9+() .-]*$'),
  updated_by text not null default '',
  updated_at timestamptz not null default now()
);

alter table public.contacts enable row level security;

-- נדרש כי ביצירת הפרויקט לא סומן "Grant API access to new tables automatically"
grant select, insert, update, delete on public.contacts to authenticated;

-- רק משתמש מחובר יכול לקרוא ולעדכן
create policy "contacts read"   on public.contacts for select to authenticated using (true);
create policy "contacts insert" on public.contacts for insert to authenticated with check (true);
create policy "contacts update" on public.contacts for update to authenticated using (true) with check (true);
create policy "contacts delete" on public.contacts for delete to authenticated using (true);
