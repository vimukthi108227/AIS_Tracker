AIS TRACKER V4.5 — OUTSOURCE DUPLICATE IN PREVENTION & DELETE/RESTORE

Requested behavior:
1. Prevent accidental duplicate IN transactions.
   - The website checks for an existing IN row with the same Gate Pass No., Profile,
     Item Code, Length and PCS quantity before saving.
   - Duplicate attempts are blocked with a warning that identifies the existing row.
   - A Supabase trigger provides a second duplicate check for direct/concurrent inserts.
2. Prevent receiving more PCS than the remaining OUT quantity for the same
   Profile + Item Code + Length.
3. Add an Admin-only Delete action to each IN transaction row.
   - Delete confirmation displays the transaction identity.
   - Deleting an incorrect IN row removes only that IN transaction.
   - Existing OUT rows are preserved.
   - The profile/length outstanding balance is recalculated automatically as
     Total OUT PCS/KG minus remaining IN PCS/KG, so the deleted IN quantity
     is added back to the outstanding outsource balance.
4. All profile values can be selected from Master Catalog; the old 1038/1049-only
   database check is removed by the supplied migration.

IMPORTANT DEPLOYMENT:
- Extract this ZIP and replace the website files in the existing GitHub repository.
- Before testing duplicate protection and Delete, open Supabase SQL Editor and run:
  supabase_outsource_duplicate_delete_fix_v2.sql
- Do NOT drop/recreate outsource_records or any existing tables.
- Existing records are preserved by the migration. Existing duplicate IN rows are
  not automatically deleted; review the IN table and delete the incorrect row(s).
- Delete permission follows the same anon/authenticated RLS pattern as the current
  application insert policy. The UI restricts the Delete button to Admin. For a
  stronger server-enforced role boundary, the project should move to Supabase Auth
  roles/RPC authorization rather than relying on the app's client-side role flag.

CALCULATION:
Outstanding PCS = Total OUT PCS - Total IN PCS
Outstanding KG = Total OUT KG - Total IN KG
After deleting a mistaken IN row, Total IN decreases and outstanding PCS/KG rises
automatically. The matching OUT movement remains unchanged.

VALIDATION:
Static JavaScript syntax, HTML IDs, CSS braces and ZIP integrity are checked.
Live Supabase behavior requires running the migration and testing with the deployed
project's Supabase credentials.
