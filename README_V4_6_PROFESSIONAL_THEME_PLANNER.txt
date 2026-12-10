AIS TRACKER V4.6 — PROFESSIONAL THEME + PLANNER VIEW-ONLY
========================================================

WHAT CHANGED
------------
1. Applied a consistent professional industrial theme across the existing pages:
   stronger page headings, readable contrast, refined cards, cleaner tables,
   improved button/input states, subtle transitions and responsive layouts.
2. Refined the Outsource page:
   - premium entry panel styling
   - clearer Monthly Weight Summary KPI cards
   - improved profile/item/length weight-balance table
   - improved OUT and IN ledger readability and totals
   - Admin-only delete action; Planner sees a view-only indicator
3. Planner access:
   - Planner can navigate and view all application pages and existing reports.
   - Planner data-entry fields and submit forms are disabled.
   - Mutation buttons/actions are blocked with a view-only message.
   - Filters, page navigation, refresh, Excel, PDF and print remain usable.
   - A visible PLANNER VIEW · READ ONLY badge is shown.
4. Admin retains the existing entry, edit, delete, upload, reset and planning functions.
5. Added CSS/JS cache-busting version strings so GitHub Pages fetches the update.

DATA / DATABASE SAFETY
----------------------
- This is a front-end presentation and role-UI update.
- No Supabase tables, columns, policies, records, stock values, PO data,
  production history, outsource transactions or Master Catalog data were changed.
- Existing SQL migrations are retained unchanged in the package.
- No new SQL migration is required for this V4.6 front-end update.

IMPORTANT SECURITY NOTE
-----------------------
The existing Admin/Planner login is implemented in the browser-side application.
This V4.6 update enforces Planner read-only behavior in the website UI. It does
not replace server-side authorization. For protection against direct API access,
Supabase RLS must independently restrict writes to authenticated Admin identities;
a browser-side role/password check alone cannot provide database-level security.
Do not treat this UI change as a substitute for Supabase Auth + role-based RLS.

DEPLOYMENT (GITHUB PAGES)
-------------------------
1. Back up the current GitHub repository and Supabase database before deployment.
2. Extract this ZIP.
3. Replace the existing repository files with the package files, preserving all
   filenames and assets. At minimum, update index.html, script.js, style.css,
   theme-glassmorphism.css (keep the existing file) and add
   theme-professional-v4-6.css. Keep all image assets and SQL files.
4. Commit and push to the same GitHub Pages branch/repository.
5. Wait for GitHub Pages to finish publishing.
6. Open https://vimukthi108227.github.io/AIS_Tracker/ and press Ctrl+F5.

CHECKLIST AFTER DEPLOYMENT
--------------------------
- Admin login: confirm dashboard, Production, Orders, Packing & Shipment,
  Quality & Reject, Cardboard Stock, Extrusion, WIP, Planning PL, Kaizen,
  Management and Outsource pages load.
- Outsource: verify monthly PCS/KG totals, profile/item/length balances,
  OUT/IN tables, and Admin-only IN delete button.
- Planner login: confirm every page is viewable; entry/edit/delete/reset controls
  are unavailable; filters and exports still work.
- Compare existing Supabase totals and sample records before normal operation.

VALIDATION
----------
- JavaScript syntax check: node --check script.js (passed during package build).
- HTML duplicate ID check: 732 IDs scanned; no duplicates found.
- ZIP archive integrity: checked after packaging.
- A live authenticated Supabase/GitHub Pages end-to-end test was not performed
  from this build environment. Complete the checklist above after deployment.
