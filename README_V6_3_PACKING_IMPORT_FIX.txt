AIS TRACKER V6.3 — PACKING LIST EXCEL IMPORT FIX

ROOT CAUSE
The uploaded workbook has Profile No., Item Code, Number of Crates,
Pcs per Crate and Total Qty, but no Crate No column. The previous importer
incorrectly required Crate No, so it stopped with "Required columns not found".

FIX
- Crate No is optional.
- Profile No. is accepted as Profile.
- Item Code header whitespace is normalized.
- Number of Crates + Pcs per Crate is accepted.
- Total Qty is validated against Number of Crates × Pcs per Crate.
- If Crate No is absent, generated crate groups are created per populated
  product row (e.g. 1-i, 1-ii, 2-i).
- Existing explicit Crate No sheets remain supported.
- Existing Packing List rows are never overwritten; duplicate checks remain.
- No Supabase schema change is required.

IMPORTANT
Generated crate numbering treats each populated product row as a separate
crate group. Review the resulting crate list before marking crates complete.
Master Catalog matching and existing duplicate checks still apply.

DEPLOYMENT
1. Back up the current repository and Supabase database.
2. Extract this ZIP into the AIS_Tracker repository root, replacing app files.
3. Commit and push to GitHub.
4. Wait for GitHub Pages to deploy; hard-refresh with Ctrl+F5.
5. Retry the same workbook using the intended month/container.
6. Confirm the row count and crate breakdown before proceeding.
