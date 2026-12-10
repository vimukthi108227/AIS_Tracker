AIS TRACKER V6.0 — ALUMEX CORPORATE CLARITY THEME
=================================================

WHAT CHANGED
------------
- Applied a consistent Alumex-inspired navy, deep green and teal corporate palette.
- Improved typography hierarchy, font clarity, contrast and numeric readability.
- Fixed the Packing List banner heading contrast (white text on a dark corporate banner).
- Fixed PO Material Requirement hero contrast by restoring its dark teal gradient and white text.
- Fixed Team Daily Plan vs Actual Production hero contrast and text visibility.
- Standardized card surfaces, form fields, table headers/rows, navigation and action buttons.
- Added clear keyboard focus states and reduced-motion accessibility support.
- Retained responsive behavior for desktop and tablet layouts.

DATA / FUNCTIONALITY SAFETY
---------------------------
- Presentation-only update. No JavaScript business logic was edited.
- No Supabase tables, columns, policies, SQL migrations or records were changed.
- No localStorage keys, saved PO, Production, Master Catalog, Stock, Packing List,
  Crate, Shipment, Outsource or Extrusion data were intentionally changed.
- Existing V5.3 crate completion Box -> Crate transfer fix is retained as-is.
- Existing undo/reversal behavior, exports, page navigation and role restrictions are retained.

FILES
-----
This package is based on AIS Tracker V5.3 and includes the complete website source,
existing assets, existing SQL files and the new theme-alumex-v6.css stylesheet.

DEPLOYMENT
----------
1. Back up the current GitHub repository and take a Supabase database backup first.
2. Extract this ZIP.
3. Upload all extracted files to the root of the existing AIS_Tracker GitHub repository.
   Keep the original filenames and image assets together.
4. Commit and push the changes to the existing GitHub Pages branch.
5. Wait for GitHub Pages deployment.
6. Open https://vimukthi108227.github.io/AIS_Tracker/ and hard-refresh with Ctrl+F5.

RECOMMENDED VISUAL CHECKS
-------------------------
- Packing & Shipment > Packing List Tracker: banner title must be white and readable.
- Orders > PO Material Requirement: hero heading, kicker and description must be readable.
- Production > Team Plan vs Actual: title and description must be readable.
- Check all major tabs, filters, forms, tables, exports and responsive layout.

IMPORTANT LIMITATION
--------------------
The package was statically checked locally. It has not been deployed to GitHub Pages,
and no authenticated live Supabase/browser end-to-end test was performed here.
Do not use this theme-only release to repair or overwrite incorrect live stock values.
If live data is already incorrect, reconcile it separately from a verified database backup.
