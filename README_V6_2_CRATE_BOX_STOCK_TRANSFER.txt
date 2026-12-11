AIS TRACKER V6.2 — PACKING LIST BOX / CRATE STOCK TRANSFER
=============================================================

BASE
----
Built on the V6.1 Alumex Font Clarity package.

BEHAVIOUR
---------
When an Admin marks a Packing List crate as complete:
- Reads the exact Packing List rows for the selected month/container/crate.
- Groups quantities by Profile + Item Code + Length.
- Finds all matching Master Catalog database rows.
- Transfers the exact whole PCS from Box Stage (box_qty) to Crate Stage (crate_qty).
- Saves row-level movement details with the completion state.

When the Admin removes the completion tick:
- Reverses the exact saved movement rows.
- Adds the PCS back to Box Stage and deducts them from Crate Stage.
- Refuses to reverse if Crate Stage no longer contains the exact PCS.

SAFETY
------
- Does not silently create stock: if Box Stock is less than the crate PCS,
  the operation is blocked and no completion is saved.
- Supports duplicate Master Catalog rows with the same Profile / Item / Length
  by distributing the transfer across their underlying database rows.
- Uses saved row IDs so undo returns PCS to the same catalog rows.
- Existing legacy completion flags without movement details are preserved.
  Clearing such a legacy flag does NOT change stock; a warning is displayed
  because the old record does not identify which stock rows were moved.
- On write or state-save failure, attempts to roll back the rows changed
  during the current operation.
- Does not alter historical Packing List records, PO data, or Supabase schema.

DEPLOYMENT
----------
1. Back up the current GitHub repository and Supabase database.
2. Extract all files from this ZIP into the existing AIS_Tracker repository root.
3. Commit/push and wait for GitHub Pages to deploy.
4. Hard-refresh the website with Ctrl+F5.
5. Test with a crate whose matching Master Catalog Box Stock is at least
   the crate's required PCS. Verify Box decreases and Crate increases by
   exactly the same PCS. Untick and verify the reverse.

IMPORTANT
---------
This is a static source/package check, not a live Supabase deployment test.
No historical stock values are automatically recalculated or repaired.
