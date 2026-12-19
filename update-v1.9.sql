-- Field Notes database update for app version 1.9 (your picks follow your account: daily target, theme, shopping ticks).
-- Paste into Supabase → SQL Editor → New query, then press Run. Safe to run more than once. It adds one new table and changes nothing you have logged.
-- (Supabase may warn about "destructive operations" because of the drop policy line — it only replaces the privacy rule on this new table.)

create table if not exists public.settings (
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  key text not null,
  value text,
  updated_at timestamptz not null default now(),
  primary key (user_id, key)
);

-- Only you can see or change your own picks.
alter table public.settings enable row level security;
drop policy if exists "own settings" on public.settings;
create policy "own settings" on public.settings for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
