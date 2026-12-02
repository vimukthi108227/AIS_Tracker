AIS TRACKER — V4 PLANNING PL UPDATE

Changes in this release:
1. Top navigation label changed from "Crate Planning 2D" to "Planning PL".
2. Manual Next PL builder now has Profile, Length and Item Code selectors. Item Code options are drawn from matching PO / Master Catalog rows.
3. Matching open PO shipment balances are displayed separately by PO for the selected Profile + Length + Item Code.
4. Each PO row accepts a separate Next PL PCS allocation. The allocation is checked against that PO's remaining shipment balance and KG is calculated from the Master Catalog unit weight.
5. The lower allocation summary now lists PO Number, Profile, Item Code, Length, allocated PCS, unit weight and total weight per PO line, with a per-line remove action and overall totals.
6. Next PL Excel export includes shipment balance and allocated Next PL weight columns.

DEPLOYMENT
- Back up the existing GitHub repository before replacing files.
- Extract this ZIP and replace the website files in the existing repository.
- Commit / push the changes and hard-refresh the site (Ctrl+F5).
- No database migration is required for this front-end update.

IMPORTANT
- The planner reads PO, shipment and Master Catalog data from the existing application data sources.
- Verify the allocations with a small test plan before finalizing a live shipment.
- Existing PO, shipment, packing-list, stock and WIP records are not deleted or migrated by this update.
