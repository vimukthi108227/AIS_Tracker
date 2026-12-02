-- AIS Tracker: Monthly WIP Management (additive migration)
-- Creates a separate WIP audit table. Existing production, Master Catalog,
-- extrusion receipts, stock movements, PO and shipment rows are not rewritten.

create table if not exists public.ais_wip_entries (
  id bigserial primary key,
  wip_type text not null check (wip_type in ('PROFILE','EXTRUSION')),
  wip_date date not null,
  month_start date not null,
  profile text not null,
  profile_length numeric(14,2) not null check (profile_length > 0),
  item_code text not null default '',
  stage text not null default '',
  qty bigint not null check (qty > 0),
  trolley_no text not null default '',
  note text not null default 'WIP',
  created_at timestamptz not null default now(),
  constraint ais_wip_first_day_check check (
    wip_date = month_start and extract(day from wip_date) = 1
    and month_start = date_trunc('month', wip_date)::date
  ),
  constraint ais_wip_type_fields_check check (
    (wip_type = 'PROFILE' and item_code <> '' and stage in ('cut_qty','punch_qty','wrap_qty','box_qty','crate_qty'))
    or
    (wip_type = 'EXTRUSION' and item_code = '' and stage = '')
  )
);

create index if not exists ais_wip_entries_month_type_idx
  on public.ais_wip_entries (month_start, wip_type);
create index if not exists ais_wip_entries_profile_length_idx
  on public.ais_wip_entries (profile, profile_length, item_code);

alter table public.ais_wip_entries enable row level security;
drop policy if exists ais_wip_entries_select_all on public.ais_wip_entries;
drop policy if exists ais_wip_entries_insert_all on public.ais_wip_entries;
drop policy if exists ais_wip_entries_update_all on public.ais_wip_entries;
drop policy if exists ais_wip_entries_delete_all on public.ais_wip_entries;
create policy ais_wip_entries_select_all on public.ais_wip_entries
  for select to anon, authenticated using (true);
create policy ais_wip_entries_insert_all on public.ais_wip_entries
  for insert to anon, authenticated with check (true);
create policy ais_wip_entries_update_all on public.ais_wip_entries
  for update to anon, authenticated using (true) with check (true);
create policy ais_wip_entries_delete_all on public.ais_wip_entries
  for delete to anon, authenticated using (true);

grant select, insert, update, delete on public.ais_wip_entries to anon, authenticated;
grant usage, select on sequence public.ais_wip_entries_id_seq to anon, authenticated;
notify pgrst, 'reload schema';
