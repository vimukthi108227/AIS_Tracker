AIS TRACKER V5.2 — CURRENT PL / SHIPMENT / STOCK SUMMARY
=======================================================

NEW FEATURE
-----------
Packing & Shipment > Packing List Tracker now includes a fourth view:
"Current PL / Shipment / Stock".

The new summary groups records by Profile + Item Code + Length and displays:
- Current PL Qty (PCS) for the selected active Packing List month/container.
- Pending Shipment Balance (PCS), aggregated from open Production Order lines
  after recorded shipments.
- Balance After Current PL (PCS).
- Master Catalog Cut, Punch, Wrapping, Box and Crate stock quantities.
- Total Stock (PCS), calculated as the sum of those five Master Catalog stages.
- PO number references.

FILTERS / OUTPUT
----------------
- Filter by Profile and Item Code; search Profile, Item Code, Length or PO.
- Excel export uses the visible filtered summary.
- Print opens a landscape A4 print layout.

CALCULATION / DATA SOURCE
-------------------------
- Current PL Qty: only the selected active month + container Packing List.
- Shipment Balance: sum of PO Required minus Already Shipped, grouped by
  Profile / Item Code / Length.
- Balance After Current PL: Shipment Balance minus Current PL Qty.
- Stage stock: matching Master Catalog row, using cut_qty / punch_qty /
  wrap_qty / box_qty / crate_qty mapped to the app's cutQty / punchQty /
  wrapQty / boxQty / crateQty fields.
- Total Stock: Cut + Punch + Wrapping + Box + Crate.
- Historical/completed PL records are not added to Current PL Qty.

No SQL migration is required. Existing Supabase data and schema are not changed.

DEPLOY
------
Back up the current GitHub repository, extract this ZIP, upload all files to
the existing AIS_Tracker repository, commit, wait for GitHub Pages deployment,
then hard-refresh the browser with Ctrl+F5.

TEST
----
1. Open Packing & Shipment > Packing List Tracker.
2. Select "Current PL / Shipment / Stock".
3. Verify a few known Profile / Item Code / Length rows against active PL,
   PO / Shipment records and Master Catalog stage balances.
4. Test Profile and Item filters.
5. Test Excel export and A4 Print.
