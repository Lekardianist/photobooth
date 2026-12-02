create table if not exists public.photostrips (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  storage_path text not null unique,
  frame_name text not null default 'default',
  photo_count smallint not null default 3 check (photo_count = 3)
);

alter table public.photostrips enable row level security;
grant insert on public.photostrips to anon, authenticated;

drop policy if exists "Allow photobooth metadata inserts" on public.photostrips;
create policy "Allow photobooth metadata inserts"
  on public.photostrips
  for insert
  to anon, authenticated
  with check (
    photo_count = 3
    and storage_path ~ '^[0-9]{4}-[0-9]{2}-[0-9]{2}/[0-9a-f-]{36}\.png$'
  );

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('photostrips', 'photostrips', false, 26214400, array['image/png'])
on conflict (id) do update
set public = false,
    file_size_limit = 26214400,
    allowed_mime_types = array['image/png'];

grant insert on storage.objects to anon, authenticated;

drop policy if exists "Allow photobooth strip uploads" on storage.objects;
create policy "Allow photobooth strip uploads"
  on storage.objects
  for insert
  to anon, authenticated
  with check (
    bucket_id = 'photostrips'
    and name ~ '^[0-9]{4}-[0-9]{2}-[0-9]{2}/[0-9a-f-]{36}\.png$'
  );
