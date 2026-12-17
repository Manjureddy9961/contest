-- Run once in Supabase SQL Editor for an existing installation.
alter table entries drop column if exists entry_code;

drop function if exists my_rank(text, text);
create function my_rank(p_phone text, p_email text)
returns table(name text, rank int)
language sql security definer set search_path = public as $$
  select name, rank from entries
  where phone = trim(p_phone) and email = lower(trim(p_email));
$$;
grant execute on function my_rank(text, text) to anon;
