-- Run this once in Supabase: SQL Editor > New query > Run

create table if not exists public.greetings (
  id text primary key check (id ~ '^[a-z0-9]{8}$'),
  data jsonb not null check (pg_column_size(data) < 30000),
  edit_token text not null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
alter table public.greetings enable row level security;

-- Anyone can read a greeting (but never the edit_token) and create one.
revoke all on public.greetings from anon, authenticated;
grant select (id, data, created_at) on public.greetings to anon;
grant insert (id, data, edit_token) on public.greetings to anon;
create policy "read greetings"   on public.greetings for select to anon using (true);
create policy "create greetings" on public.greetings for insert to anon with check (true);

-- Editing only with the secret token kept on the creator's device.
create or replace function public.update_greeting(p_id text, p_token text, p_data jsonb)
returns boolean language plpgsql security definer set search_path = public as $$
begin
  if pg_column_size(p_data) >= 30000 then return false; end if;
  update public.greetings set data = p_data, updated_at = now()
   where id = p_id and edit_token = p_token;
  return found;
end $$;
revoke all on function public.update_greeting(text, text, jsonb) from public;
grant execute on function public.update_greeting(text, text, jsonb) to anon;

-- Public bucket for photos and music (anyone can upload, nobody can overwrite or delete).
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('giftly', 'giftly', true, 15728640,
  array['image/jpeg','image/png','image/webp','image/gif','audio/mpeg','audio/mp4','audio/ogg','audio/wav','audio/webm','audio/aac','audio/x-m4a'])
on conflict (id) do nothing;
create policy "anon upload to giftly" on storage.objects for insert to anon with check (bucket_id = 'giftly');
