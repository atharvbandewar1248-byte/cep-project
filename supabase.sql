create table if not exists public.complaints (
  id text primary key,
  name text not null,
  mobile text not null,
  category text not null,
  dept text not null,
  ward text not null,
  priority text not null,
  landmark text not null,
  lat double precision,
  lng double precision,
  description text not null,
  photo text,
  proof_photo text,
  status text not null default 'Pending',
  created_at text not null,
  resolution_note text not null default ''
);

grant usage on schema public to anon, authenticated;
grant select, insert, update, delete on table public.complaints to anon, authenticated;

alter table public.complaints enable row level security;

drop policy if exists "Public read complaints" on public.complaints;
create policy "Public read complaints"
  on public.complaints for select
  to anon, authenticated
  using (true);

drop policy if exists "Public insert complaints" on public.complaints;
create policy "Public insert complaints"
  on public.complaints for insert
  to anon, authenticated
  with check (true);

drop policy if exists "Public update complaints" on public.complaints;
create policy "Public update complaints"
  on public.complaints for update
  to anon, authenticated
  using (true)
  with check (true);

drop policy if exists "Public delete complaints" on public.complaints;
create policy "Public delete complaints"
  on public.complaints for delete
  to anon, authenticated
  using (true);
