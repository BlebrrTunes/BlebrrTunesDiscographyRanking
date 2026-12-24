-- Run this in the Supabase SQL Editor.
create table if not exists public.rankings (
  id bigint generated always as identity primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  song_title text not null,
  rank integer not null check (rank between 1 and 20),
  created_at timestamptz not null default now(),
  unique (user_id, song_title),
  unique (user_id, rank)
);
alter table public.rankings enable row level security;
drop policy if exists "Users can read their own rankings" on public.rankings;
create policy "Users can read their own rankings" on public.rankings
for select to authenticated using (auth.uid() = user_id);
drop policy if exists "Users can insert their own rankings" on public.rankings;
create policy "Users can insert their own rankings" on public.rankings
for insert to authenticated with check (auth.uid() = user_id);
drop policy if exists "Users can update their own rankings" on public.rankings;
create policy "Users can update their own rankings" on public.rankings
for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
drop policy if exists "Users can delete their own rankings" on public.rankings;
create policy "Users can delete their own rankings" on public.rankings
for delete to authenticated using (auth.uid() = user_id);
