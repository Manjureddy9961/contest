-- Run once in Supabase > SQL Editor

create table entries (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  email text not null unique,
  phone text not null unique,
  photo_path text not null,
  rank int check (rank is null or rank >= 1),
  created_at timestamptz default now()
);

-- Remove the legacy code column when upgrading an existing database.
alter table entries drop column if exists entry_code;

alter table entries enable row level security;

-- Visitors can only submit an entry (they can never read or edit)
create policy "public can insert" on entries
  for insert to anon with check (rank is null);

-- Private photo bucket: visitors can upload, only the admin can view
insert into storage.buckets (id, name, public) values ('photos', 'photos', false);
create policy "public can upload photos" on storage.objects
  for insert to anon with check (bucket_id = 'photos');

-- Admin (logged-in user) access
create policy "admin read" on entries for select to authenticated using (true);
create policy "admin update" on entries for update to authenticated using (true);
create policy "admin delete" on entries for delete to authenticated using (true);
create policy "admin read photos" on storage.objects for select to authenticated using (bucket_id = 'photos');
create policy "admin delete photos" on storage.objects for delete to authenticated using (bucket_id = 'photos');

-- Public leaderboard: name + rank only, top 50
create or replace function leaderboard()
returns table(name text, rank int)
language sql security definer set search_path = public as $$
  select name, rank from entries where rank is not null order by rank asc, created_at asc limit 50;
$$;
grant execute on function leaderboard() to anon;

-- "My rank": requires the matching email address and phone number.
drop function if exists my_rank(text, text);
create function my_rank(p_phone text, p_email text)
returns table(name text, rank int)
language sql security definer set search_path = public as $$
  select name, rank from entries
  where phone = trim(p_phone) and email = lower(trim(p_email));
$$;
grant execute on function my_rank(text, text) to anon;
