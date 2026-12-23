-- Run once in the Supabase SQL Editor to create the public ranking table.
create table public.scores (
  id bigint generated always as identity primary key,
  name text not null check (char_length(btrim(name)) between 1 and 12),
  score int not null check (score between 1 and 1000000),
  level int not null check (level between 1 and 18),
  created_at timestamptz not null default now()
);
alter table public.scores enable row level security;
create policy "anyone can read" on public.scores for select to anon using (true);
create policy "anyone can add" on public.scores for insert to anon with check (true);
grant select, insert on public.scores to anon;
