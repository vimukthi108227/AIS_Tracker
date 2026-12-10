-- AIS Tracker V4.5: Outsource duplicate-IN prevention + safe mistaken-IN deletion.
-- Additive migration. Existing OUT/IN records are preserved; no historical rows are changed.
-- Apply this SQL once in Supabase SQL Editor before deploying the V4.5 website.

-- The UI now reads all profiles from Master Catalog. Remove the older hard-coded
-- 1038/1049-only profile check without touching existing records.
alter table public.outsource_records
  drop constraint if exists outsource_records_profile_check;

alter table public.outsource_records
  add constraint outsource_records_profile_nonempty_check
  check (length(btrim(profile)) > 0);

-- Serialize identical IN attempts, then reject a repeated gate-pass/profile/item/length/PCS.
-- Existing duplicate rows are intentionally not removed; Admin can review and delete
-- incorrect IN rows from the website table.
create or replace function public.ais_prevent_duplicate_outsource_in()
returns trigger
language plpgsql
as $$
begin
  if upper(new.direction) = 'IN' then
    perform pg_advisory_xact_lock(
      hashtext(
        lower(btrim(new.gate_pass_no)) || '|' ||
        btrim(new.profile) || '|' ||
        lower(btrim(new.item_code)) || '|' ||
        round(new.length_mm, 2)::text || '|' ||
        new.qty_pcs::text
      )
    );

    if exists (
      select 1
      from public.outsource_records r
      where upper(r.direction) = 'IN'
        and lower(btrim(r.gate_pass_no)) = lower(btrim(new.gate_pass_no))
        and btrim(r.profile) = btrim(new.profile)
        and lower(btrim(r.item_code)) = lower(btrim(new.item_code))
        and round(r.length_mm, 2) = round(new.length_mm, 2)
        and r.qty_pcs = new.qty_pcs
    ) then
      raise exception
        'Duplicate IN blocked: this gate pass, profile, item code, length and PCS quantity already exist. Review the existing IN transaction.';
    end if;
  end if;

  return new;
end;
$$;

drop trigger if exists trg_ais_prevent_duplicate_outsource_in
  on public.outsource_records;

create trigger trg_ais_prevent_duplicate_outsource_in
before insert on public.outsource_records
for each row
execute function public.ais_prevent_duplicate_outsource_in();

-- Permit deletion of a mistaken IN movement. The website only displays the
-- Delete button for IN records and checks the current Admin role before calling delete.
alter table public.outsource_records enable row level security;

drop policy if exists "outsource_records_delete" on public.outsource_records;
create policy "outsource_records_delete"
  on public.outsource_records
  for delete
  to anon, authenticated
  using (true);

grant delete on public.outsource_records to anon, authenticated;

notify pgrst, 'reload schema';
