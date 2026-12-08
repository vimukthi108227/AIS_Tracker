AIS TRACKER V4.3 — PO MATERIAL REQUIREMENT

Added a new Orders submenu: “PO Material Requirement”.

The read-only report shows each Production Order line by PO Number, Profile, Item Code and Cut Length:
- Ordered PCS, shipped PCS and pending PCS.
- PCS per cardboard box from the exact matching Master Catalog item.
- Required cardboard boxes = ceil(pending PCS / PCS per box).
- Extrusion length from the exact matching Master Catalog item.
- PCS per extrusion = floor(extrusion length / cut length).
- Required extrusions = ceil(pending PCS / PCS per extrusion).

The report includes PO and Profile filters, summary totals, Excel export and print.
It recalculates from existing PO records, shipment history and Master Catalog data.
No database tables, Supabase records, or existing PO / shipment / stock data are modified.
If an exact Master Catalog item or valid extrusion capacity is missing, the report shows a missing marker instead of guessing.

Validation performed:
- Node JavaScript syntax check.
- HTML IDs checked for duplicates.
- HTML parsed and report structure checked.
- CSS brace balance and ZIP integrity checked.
- Source-level validation only; no live authenticated Supabase end-to-end session was available.
