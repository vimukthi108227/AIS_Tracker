AIS TRACKER V5.3 — CRATE COMPLETION STOCK TRANSFER FIX
======================================================

ROOT CAUSE
----------
The previous crate completion handler added the crate PCS to master_catalog.crate_qty
without deducting the same PCS from master_catalog.box_qty. This inflated total stock
and left Box Stock overstated.

CORRECTED BEHAVIOUR
-------------------
When an Admin marks a crate complete:
- Resolve each Packing List line to the exact Master Catalog row using
  Profile + Item Code + Length (case/whitespace normalized).
- Group same catalog rows inside the crate and sum their PCS.
- Re-read live Supabase stock for each matched Master Catalog row.
- Require Box Stock >= the full crate PCS for that profile/item/length.
- Deduct exactly that PCS from box_qty and add exactly that PCS to crate_qty.
- Do not deduct from Wrapping, Punch or Cut stock.
- Save the exact movement (boxDeducted and crateAdded) with the completion state.
- If a later line or save fails, attempt to roll back stock rows already updated.
- If Packing List rows cannot be matched, do not save a stock-less completion flag.

WHEN UNMARKING / UNDOING
------------------------
- Read the saved movement amounts.
- Add the original boxDeducted PCS back to Box Stock.
- Deduct the original crateAdded PCS from Crate Stock.
- Do not change other stages.
- Duplicate completion is blocked; the existing completion state is checked before moving stock.

IMPORTANT FOR CRATES COMPLETED BEFORE V5.3
-----------------------------------------
Older completion records may contain stockMovements with boxDeducted = 0 because the
old handler added Crate Stock without deducting Box Stock. This release does not silently
rewrite historic stock, because current stock may have changed since those events.
For each affected old crate, Admin can unmark it and then mark it complete again:
- Unmark removes the old crate-added amount from Crate Stock (old movement did not
  deduct Box, so no Box restoration is applied).
- Mark complete again applies the corrected Box -> Crate transfer.
Only do this after verifying that the current Box Stock has enough PCS for the crate.
Do not edit Supabase values manually unless a verified backup exists.

NO SQL MIGRATION
----------------
No SQL/schema change is needed. Existing master_catalog fields and manual crate
completion records are used. Back up the repository and database before deployment.

DEPLOY
------
Upload all extracted files to the existing GitHub repository, commit, wait for Pages,
then Ctrl+F5. Test on one known crate first, compare Box and Crate stock before/after,
then test unmark/remark and a duplicate mark attempt.
