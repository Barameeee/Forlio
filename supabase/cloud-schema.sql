-- Folio V1.3. Apply to the dedicated Folio project, not an unrelated project.
begin;
create table public.folio_snapshots (
  user_id uuid primary key references auth.users(id) on delete cascade,
  revision integer not null check (revision >= 1),
  data jsonb not null check (
    coalesce(jsonb_typeof(data) = 'object' and
      jsonb_typeof(data->'transactions') = 'array' and
      jsonb_typeof(data->'budgets') = 'object' and
      jsonb_typeof(data->'categoryBudgets') = 'object', false)
    and octet_length(data::text) <= 10000000
  )
);
alter table public.folio_snapshots enable row level security;
revoke all on table public.folio_snapshots from public, anon, authenticated;
grant select, insert on table public.folio_snapshots to authenticated;
grant update (revision, data) on table public.folio_snapshots to authenticated;
create policy folio_read_own on public.folio_snapshots for select to authenticated
  using ((select auth.uid()) = user_id);
create policy folio_insert_own on public.folio_snapshots for insert to authenticated
  with check ((select auth.uid()) = user_id and revision = 1);
create policy folio_update_own on public.folio_snapshots for update to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);
-- Revision guard also enforces monotonically increasing revisions.
create function public.folio_revision_guard() returns trigger
language plpgsql security invoker set search_path = '' as $$
begin
  if new.revision <> old.revision + 1 then
    raise exception 'Revision must increase by one';
  end if;
  return new;
end;
$$;
revoke all on function public.folio_revision_guard() from public, anon, authenticated;
create trigger folio_revision_guard before update on public.folio_snapshots
for each row execute function public.folio_revision_guard();
commit;
