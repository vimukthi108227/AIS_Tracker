AIS TRACKER V5.0 — PROFESSIONAL THEME & PLANNER VISUAL UPDATE
=============================================================

WHAT'S UPDATED
--------------
1. Reworked the global visual layer with a consistent professional industrial
   palette: deep navy, teal, emerald accents, clean white surfaces and readable
   contrast.
2. Improved typography using a clear system font stack (Inter / Segoe UI /
   Roboto / Arial), stronger headings, clearer labels and easier-to-read tables.
3. Fixed the AIS Crate Packing Planner hero/header contrast shown in the supplied
   screenshot. The title, subtitle and workflow indicators now sit on a dark
   navy-to-teal gradient with clear white/mint text.
4. Refined planner navigation tabs, forms, statistics, 3D visual panels and notes.
5. Added subtle page-entry and hover animations, while respecting reduced-motion
   accessibility settings.
6. Improved merged dashboard header contrast and logo framing.
7. Kept the V4.6 Planner read-only role behavior and all existing modules.

DATA / LOGIC SAFETY
-------------------
- Theme-only update on top of the V4.6 website package.
- No application data, Supabase records, tables, columns, policies or SQL
  migrations were changed.
- Existing JavaScript business logic is unchanged.
- No new SQL migration is required.

IMPORTANT
---------
This package was created from the V4.6 package currently available in the
conversation Library. It is not a live deployment. The updated theme is
front-end styling; Planner write restrictions remain the V4.6 browser-side
role controls. Supabase RLS must independently enforce database write access.

GITHUB PAGES DEPLOYMENT
-----------------------
1. Back up the current GitHub repository and Supabase database.
2. Extract this ZIP.
3. Upload all package files to the existing AIS_Tracker repository, preserving
   image assets and SQL files. Replace index.html with the included version.
4. Ensure theme-professional-v5.css is uploaded to the repository root.
5. Commit and push to the same GitHub Pages branch.
6. Wait for Pages deployment, then open the site and press Ctrl+F5.

POST-DEPLOYMENT CHECKS
----------------------
- Open Packing & Shipment > AIS Crate Packing Planner.
- Confirm the hero heading and subtitle are clearly visible.
- Check all four planner tabs, forms, tables, 3D previews and responsive layout.
- Check Dashboard header contrast and light/dark appearance.
- Confirm Admin can still use the existing functions and Planner remains view-only.
- Compare Supabase totals and sample records before normal use.

VALIDATION
----------
- JavaScript syntax check: node --check script.js.
- HTML IDs checked for duplicates.
- ZIP integrity test completed.
- Live GitHub Pages / authenticated Supabase end-to-end testing is not available
  from this build environment and must be completed after deployment.
