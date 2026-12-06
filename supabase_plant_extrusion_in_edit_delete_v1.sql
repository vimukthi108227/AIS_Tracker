-- AIS Tracker: Plant Extrusion IN edit/delete permissions
-- Additive permission migration. Does not modify or delete existing stock records.
-- The website limits these controls to the Admin UI role. Because this app currently
-- uses client-side role selection, this policy mirrors its existing anon/authenticated
-- access model; it is NOT a server-verified Admin authorization boundary.

alter table public.extrusion_stock_movements enable row level security;

drop policy if exists "extrusion_stock_movements_update_plant_in" on public.extrusion_stock_movements;
create policy "extrusion_stock_movements_update_plant_in"
on public.extrusion_stock_movements
for update
to anon, authenticated
using (
  upper(coalesce(movement_type,'')) = 'IN'
  and coalesce(note,'') like 'Plant IN Entry%'
)
with check (
  upper(coalesce(movement_type,'')) = 'IN'
  and coalesce(note,'') like 'Plant IN Entry%'
  and qty_change > 0
  and extrusion_length > 0
);

drop policy if exists "extrusion_stock_movements_delete_plant_in" on public.extrusion_stock_movements;
create policy "extrusion_stock_movements_delete_plant_in"
on public.extrusion_stock_movements
for delete
to anon, authenticated
using (
  upper(coalesce(movement_type,'')) = 'IN'
  and coalesce(note,'') like 'Plant IN Entry%'
);

grant update, delete on public.extrusion_stock_movements to anon, authenticated;
notify pgrst, 'reload schema';


-- Keep already-created monthly opening snapshots consistent when a Plant IN
-- movement is corrected or removed. The base opening balances and all other
-- receipt / movement / cut history are retained.
create or replace function public.recalculate_extrusion_openings_after_plant_in_change()
returns trigger
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare
  v_from_month date;
  v_old_profile text;
  v_old_length numeric;
  v_new_profile text;
  v_new_length numeric;
begin
  if tg_op = 'DELETE' then
    if upper(coalesce(old.movement_type,'')) <> 'IN'
       or coalesce(old.note,'') not like 'Plant IN Entry%' then
      return old;
    end if;
    v_from_month := date_trunc('month', old.movement_date)::date;
    v_old_profile := old.profile;
    v_old_length := old.extrusion_length;
  elsif tg_op = 'UPDATE' then
    if upper(coalesce(old.movement_type,'')) <> 'IN'
       or coalesce(old.note,'') not like 'Plant IN Entry%' then
      return new;
    end if;
    v_from_month := least(
      date_trunc('month', old.movement_date)::date,
      date_trunc('month', new.movement_date)::date
    );
    v_old_profile := old.profile;
    v_old_length := old.extrusion_length;
    v_new_profile := new.profile;
    v_new_length := new.extrusion_length;
  else
    return new;
  end if;

  with changed_keys as (
    select v_old_profile as profile, v_old_length as extrusion_length
    union
    select v_new_profile, v_new_length
    where v_new_profile is not null and v_new_length is not null
  ), snapshots as (
    select s.month_start, s.profile, s.extrusion_length
    from public.extrusion_monthly_opening_balances s
    join changed_keys k
      on k.profile = s.profile
     and k.extrusion_length = s.extrusion_length
    where s.month_start >= v_from_month
  ), calculated as (
    select
      sn.month_start,
      sn.profile,
      sn.extrusion_length,
      greatest(
        0,
        coalesce((
          select b.opening_qty
          from public.extrusion_stock_opening_balances b
          where b.profile = sn.profile
            and b.extrusion_length = sn.extrusion_length
          limit 1
        ), 0)
        + coalesce((
          select sum(r.in_qty)
          from public.extrusion_receipts r
          where r.profile = sn.profile
            and r.extrusion_length = sn.extrusion_length
            and r.receipt_date < sn.month_start
        ), 0)
        + coalesce((
          select sum(m.qty_change)
          from public.extrusion_stock_movements m
          where m.profile = sn.profile
            and m.extrusion_length = sn.extrusion_length
            and m.movement_date < sn.month_start
        ), 0)
        - coalesce((
          select sum(c.deducted_extrusions)
          from public.extrusion_cut_usage c
          where c.profile = sn.profile
            and c.extrusion_length = sn.extrusion_length
            and c.movement_date < sn.month_start
        ), 0)
      )::bigint as opening_qty
    from snapshots sn
  )
  update public.extrusion_monthly_opening_balances target
     set opening_qty = calculated.opening_qty
    from calculated
   where target.month_start = calculated.month_start
     and target.profile = calculated.profile
     and target.extrusion_length = calculated.extrusion_length;

  if tg_op = 'DELETE' then return old; end if;
  return new;
end;
$$;

drop trigger if exists trg_recalculate_extrusion_openings_plant_in
on public.extrusion_stock_movements;

create trigger trg_recalculate_extrusion_openings_plant_in
after update or delete on public.extrusion_stock_movements
for each row
execute function public.recalculate_extrusion_openings_after_plant_in_change();
