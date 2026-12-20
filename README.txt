AIS Tracker — Updated Final Website Package

Deployment
1. Back up the currently deployed website folder.
2. Extract all files in this ZIP into the same website folder.
3. Keep index.html, script.js, all CSS files, and Alumex image assets together.
4. Publish using the existing GitHub / hosting workflow.

Updates
- Extrusion > Current PL Requirement: remains an independent report for the active Packing List only.
- Extrusion > All PO Pending Extrusion: a separate report covering all unshipped Production Orders and all Master Catalog profiles.
- All PO Pending Extrusion calculates open PO PCS after deducting current Cut / Punch / Wrapping / Box / Crate stock, converts pending PCS into extrusion requirements, and deducts available physical extrusion stock once per Profile + Extrusion Length group.
- Balance Work > Production Order Balance: Pending Extrusion is shown for all Production Order profiles after physical extrusion stock allocation.
- Excel and PDF exports are available for the All PO Pending Extrusion report.

Data safety
- No Supabase database rows, tables, policies, or historical records were modified while preparing this package.
- No SQL migration or database reset is required for these display / calculation changes.
- The original website pages and other functions are retained.
