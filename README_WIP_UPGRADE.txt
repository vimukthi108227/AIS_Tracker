AIS TRACKER — WIP MANAGEMENT UPGRADE
====================================

NEW MAIN TAB: WIP
-----------------
Two subtabs are included:
1. Profile WIP
   - Date, Profile, Profile Length, Item Code, Stage and PCS.
   - Date must be the first calendar day of the selected month.
   - Stage choices: Cut, Punch, Wrapping, Box, Crate.
   - Saves a separate audit row in ais_wip_entries and adds the PCS to the
     matching master_catalog stage quantity. The matching item is resolved
     by Profile + Length + Item Code; ambiguous/missing matches are rejected.
   - Table is sorted by Profile, Length, Item Code and Stage.
   - Excel and Print/PDF export are available.
2. Extrusion WIP
   - Date, Profile, Extrusion Length, optional Trolley No. and Qty.
   - Date must be the first calendar day of the selected month.
   - Saves an audit row in ais_wip_entries and a matching IN movement in
     extrusion_stock_movements with Note = WIP. The existing Extrusion Stock
     Summary therefore includes the WIP quantity automatically.
   - All Profile + Extrusion Length combinations in Master Catalog appear;
     combinations without WIP show quantity 0.
   - Excel and Print/PDF export are available.

EXTRUSION STOCK RESET
---------------------
A Reset Stock to 0 action is added to Extrusion > Stock Summary.
It records a SET adjustment equal to the negative current available balance
for each positive profile/length row. It does not delete receipts, movements,
cut usage, monthly opening balances or WIP records. Admin confirmation is
required. The existing stock summary recalculates from the ledger.

SUPABASE SETUP — REQUIRED ONCE
------------------------------
Run supabase_ais_wip_management_v1.sql in Supabase SQL Editor.
This creates only the new ais_wip_entries table, indexes and policies.
It does not update, rename or delete any existing records or tables.
The Extrusion WIP and stock reset actions also require the existing extrusion
stock movement and monthly-opening migrations to be installed and loaded.

ACCESS
------
WIP data entry and extrusion stock reset are Admin-only in the website UI.
Other roles can view WIP tables and exports. Existing app role handling is
client-side; the new table policies follow the current app's anon-key data
access pattern and do not independently validate the custom website role.

DEPLOYMENT
----------
1. Back up the existing GitHub repository and Supabase database.
2. Run the SQL migration above once.
3. Extract this ZIP and upload/replace index.html, script.js, style.css and
   the supplied Alumex image assets in the AIS_Tracker repository root.
4. Keep the SQL migration and README files for reference.
5. Commit changes and wait for GitHub Pages to publish.
6. Open https://vimukthi108227.github.io/AIS_Tracker/ and press Ctrl+F5.

TEST BEFORE LIVE USE
--------------------
- Add a small test Profile WIP row dated the first day of a month. Confirm the
  matching Master Catalog stage quantity increases by exactly the entered PCS.
- Confirm a different Item Code with the same Profile/Length is not updated.
- Add a small Extrusion WIP row. Confirm the stock summary IN and closing stock
  increase by the entered quantity and movement history note says WIP.
- Confirm all Master Catalog extrusion lengths appear with zero when no WIP
  was entered for that month.
- Test Reset Stock to 0 with a test balance and confirm the SET adjustment
  brings current stock to zero while old receipt/movement history remains.
- Verify Excel and Print/PDF exports for both subtabs.

VALIDATION LIMITATION
---------------------
Source JavaScript syntax, HTML structure, IDs, local assets and ZIP integrity
are checked locally. Live GitHub Pages, Supabase permissions and actual
production stock writes must be tested in the user's deployed environment.


V1.1 — PROFILE WIP ITEM CODE AUTO-SELECTION
-------------------------------------------
- Profile selection loads only lengths belonging to that profile in Master Catalog.
- After a length is selected, the Item Code dropdown is populated using the exact
  Profile + Length match from Master Catalog.
- If exactly one item code matches, it is selected automatically.
- If multiple item codes share the same Profile + Length, the user must choose
  the correct item code from the filtered list; the system does not guess.
- If no match exists, the form displays that no matching item code is available.
- Existing WIP records and stock records are not changed by this UI update.

Validation performed:
- node --check script.js: PASS
- HTML duplicate ID scan: PASS
- ZIP archive integrity: PASS
