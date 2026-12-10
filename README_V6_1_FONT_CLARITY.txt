AIS TRACKER V6.1 — ALUMEX FONT & BRAND CLARITY UPDATE
======================================================

This is a presentation-only update based on AIS Tracker V6.0.

CHANGES
-------
- Fixed the dashboard brand title so "AIS TRACKER | AFFORDABLE INTERIOR SYSTEMS"
  is clearly visible in white on the dark navy header.
- Increased title/subtitle clarity and improved typography hierarchy.
- Standardized font rendering, labels, form controls and table text.
- Added responsive typography adjustments for smaller screens.
- Added reduced-motion accessibility handling.

DATA AND FUNCTIONALITY
----------------------
- No application JavaScript business logic was changed.
- No Supabase schema, SQL migration, database record, policy or credentials
  were changed.
- Existing local data keys and saved records are preserved.
- Existing PO, production, stock, packing, crate, shipment, outsource,
  WIP and extrusion functions are retained from the V6.0 source package.

DEPLOYMENT
----------
1. Back up the existing GitHub repository and Supabase database.
2. Extract this ZIP.
3. Upload all extracted files to the root of the existing AIS_Tracker repository.
4. Commit/push the changes and wait for GitHub Pages deployment.
5. Open the site and hard-refresh with Ctrl+F5.

LIMITATION
----------
Static package checks only. This package has not been deployed to GitHub Pages
or tested against a live authenticated Supabase session.
