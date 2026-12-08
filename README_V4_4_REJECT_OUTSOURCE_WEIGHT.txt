AIS TRACKER V4.4 — REJECT ZERO-STOCK + OUTSOURCE WEIGHT REPORT

Reject Tracker:
- Reject records can be saved even if the relevant upstream Cut/Punch stock is zero or less than the rejected PCS.
- The reject record and weight are saved using the selected Master Catalog unit weight.
- Stage stock deduction is limited to the available PCS and never goes below zero.
- If available stock is less than rejected PCS, only available stock is deducted; the full reject PCS and weight remain recorded.
- Existing rollback/undo behavior remains in place.

Outsource Tracker:
- Profile selection is populated from all profiles in Master Catalog.
- Total OUT, total IN and net outside are shown in PCS and KG.
- Monthly OUT and IN PCS/KG summaries use the selected month (defaults to current month).
- Profile / Item Code / Length summary shows OUT PCS/KG, IN PCS/KG, and current outside balance PCS/KG.
- OUT and IN transaction tables show calculated KG per record.
- Weight calculation: Master Catalog Unit Weight (kg/pc) × transaction PCS.
- Weight is calculated at display time from the existing Master Catalog; no new database columns or migrations are required.
- Existing outsource records are unchanged; no stock ledger is altered by outsource tracking.

Preservation:
- Existing Supabase schema and data are retained.
- No existing production/PO/packing data is migrated or overwritten.

Validation:
- JavaScript syntax, HTML duplicate IDs, CSS brace balance, and ZIP integrity checked.
- Static/source validation only; live Supabase end-to-end validation requires authenticated deployment environment.
