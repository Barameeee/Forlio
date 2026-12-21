-- Folio v1.3. Run once in the Supabase SQL Editor.
begin;
create table if not exists public.folio_snapshots (
  user_id uuid primary key references auth.users(id) on delete cascade,
  revision bigint not null default 1 check (revision > 0),
  data jsonb not null check (jsonb_typeof(data) = 'object' and jsonb_typeof(data->'transactions') = 'array'),
  created_at timestamptz not null default now()
);
alter table public.folio_snapshots enable row level security;
revoke all on table public.folio_snapshots from public, anon, authenticated;
grant select, insert, update on table public.folio_snapshots to authenticated;
drop policy if exists folio_read_own on public.folio_snapshots;
drop policy if exists folio_insert_own on public.folio_snapshots;
drop policy if exists folio_update_own on public.folio_snapshots;
create policy folio_read_own on public.folio_snapshots for select to authenticated using ((select auth.uid()) = user_id);
create policy folio_insert_own on public.folio_snapshots for insert to authenticated with check ((select auth.uid()) = user_id);
create policy folio_update_own on public.folio_snapshots for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
commit;
