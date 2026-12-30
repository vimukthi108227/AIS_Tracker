AIS Tracker - Total PO Process Balance Update

New Balance Work sub-tab:
- Total PO Process Balance
- Profile filter
- PO Balance, Pending Cut, Pending Punch, Pending Wrapping, Pending Box, Complete (Box + Crate)
- Each quantity is shown in PCS and KG
- Excel export and PDF / Print export

Formulas:
PO Balance = total PO quantity - shipped quantity
Pending Cut = max(0, PO Balance - (Cut + Punch + Wrapping + Box + Crate))
Pending Punch = max(0, PO Balance - (Punch + Wrapping + Box + Crate))
Pending Wrapping = max(0, PO Balance - (Wrapping + Box + Crate))
Pending Box = max(0, PO Balance - (Box + Crate))
Complete = Box + Crate
KG = PCS x Master Catalog Unit Weight

Data protection:
No Supabase tables, policies, records or historical data are modified by this UI/report addition.
No SQL migration is included.
If a Master Catalog unit weight is missing or invalid, PCS remains visible and KG is shown as N/A rather than estimated.

Deployment:
1. Back up your current website folder.
2. Extract all files from this ZIP into the same website folder.
3. Publish using your existing GitHub / hosting workflow.


Packing List — Manual Crate Completion Fix (2026-12-29)
- Crate completion actions now carry the exact month and container represented by the rendered crate card. This prevents a later selector change or stale page context from looking up the crate in the wrong shipment.
- Rapid successive crate completion ticks are serialized through a queue, so one crate's stock transfer completes before the next begins.
- Existing transfer behavior is retained: checking moves the exact crate PCS from Master Catalog Box Stage to Crate Stage; unchecking reverses the recorded movement.
- Each completion is idempotent: a crate already marked complete cannot transfer the same stock again.
- If any step fails, the existing rollback path attempts to restore the affected stock rows and leaves the completion state unchanged.


Critical browser runtime fix (2026-12-29):
- Fixed the Manual Complete click handlers for both the detailed crate cards and the Ready-to-Pack crate list.
- The previous build inserted JSON double-quoted strings inside double-quoted HTML onclick attributes. This caused the browser to truncate the handler and raise "SyntaxError: Unexpected end of input" when the checkbox was clicked.
- Crate ID, month and container are now safely escaped as single-quoted JavaScript arguments within the HTML attribute.
- The serialized stock-transfer queue and existing Box <-> Crate stock movement / rollback behavior are retained.
- This is a website-code fix only. No database rows, records, tables or policies were changed.


Packing List — Shipment-wide crate completion and undo (2026-12-29)
- Complete Shipment now checks every unique crate in the selected Month + Container.
- Any crate without a saved manual completion is completed using the existing audited Box Stage -> Crate Stage stock transfer, grouped by Profile + Item Code + Length and exact Master Catalog database rows.
- Crates already completed manually are skipped; their stock is not transferred twice.
- Shipment state is saved only after all crate stock movements succeed.
- If any crate fails, newly completed crates from this attempt are reversed and the shipment is not marked complete.
- Reopen / Undo Shipment removes all saved completion ticks for that shipment and reverses each recorded movement from Crate Stage -> Box Stage.
- If reopening fails part-way, already reversed crates are re-completed as compensation.
- Manual crate operations are blocked while a shipment batch is running; the internal batch uses the same serialized and idempotent per-crate handler.
- Shipment state database errors are now reported and treated as failures.
- No packing_list records, historical rows, Master Catalog definitions, PO records, or other business data are deleted or reset.

Important:
- Historical manual completion records created by an older build that do not contain stockMovements cannot be safely reversed automatically, because the exact original row-level PCS movement was not recorded. Such records are retained and the existing handler warns before clearing them. Verify those legacy crates manually before undoing them.
- This package has been syntax-checked and the batch complete/undo workflow has been tested with simulated stock movements. Live Supabase testing is still required before production use.


Outsource IN / OUT transaction filters (2026-12-30)
- Separate filters on OUT Transactions and IN Transactions: Gate Pass No. (text search), Profile and Item Code.
- Each table has independent Clear, Excel, PDF and browser Print actions.
- Table totals update to the filtered records. Excel/PDF/Print export only the filtered rows.
- Filtering is client-side over existing loaded outsource_records. No database rows or schema are changed.
