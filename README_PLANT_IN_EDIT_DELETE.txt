AIS TRACKER — PLANT EXTRUSION IN RECORD EDIT / DELETE PATCH

WHAT CHANGED
- Plant Extrusion IN history now has Edit and Delete actions for Admin.
- Edit loads the original Date, Trolley No., Profile, Extrusion Length, IN Quantity and Note into the form.
- Saving an edit updates the existing stock movement row; it does not create a duplicate movement.
- Deleting removes the selected Plant IN stock movement after a confirmation showing its quantity.
- The physical extrusion stock is calculated from the stock movement ledger. Updating a row recalculates its contribution; deleting a row removes that IN quantity from the ledger and refreshes Stock Summary, movement history, PO view and Current PL requirement.
- Planner/non-admin users see the history read-only.
- Existing PO-linked receipts, cut usage, WIP, production history and other stock movements are not directly modified.

INSTALL
1. Back up the current GitHub repository and Supabase database.
2. In Supabase SQL Editor, run: supabase_plant_extrusion_in_edit_delete_v1.sql
3. Upload all files from v4work to the root of the existing AIS_Tracker GitHub repository, replacing matching frontend files.
4. Commit and push. Hard refresh the site with Ctrl+F5.
5. As Admin, test edit on one Plant IN record, verify the quantity change in Extrusion Stock Summary, then test delete on a separate test record.
6. Confirm Planner can view history but cannot see Edit/Delete buttons.

IMPORTANT SECURITY NOTE
The current app's role check is client-side. This migration grants update/delete to anon/authenticated for rows marked as Plant IN Entry so it matches the app's existing access model. UI restrictions are not a server-side Admin security boundary. For strict Admin-only database security, migrate the app to Supabase Auth roles/RPC or an Edge Function with verified server-side authorization.

HISTORICAL SNAPSHOT NOTE
The live stock ledger is refreshed after changes. If your project stores finalized monthly opening-balance snapshots, editing/deleting a movement from a month whose opening snapshot has already been finalized may require recalculating subsequent monthly opening snapshots. Do not edit/delete old-month records until historical snapshot handling is confirmed in your database.
