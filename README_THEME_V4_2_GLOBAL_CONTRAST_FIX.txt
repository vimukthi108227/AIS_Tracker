AIS TRACKER V4.2 — GLOBAL PAGE & SUBTAB CONTRAST FIX

Based on the supplied V4.1 Master Catalog Excel/PDF/Print package.

VISUAL REPAIRS
- Fixed WIP Management hero banner contrast (the white heading and copy were washed out by the generic glass-card background override).
- Fixed AIS Crate Packing Planner / Planning PL hero banner contrast.
- Applied consistent contrast to the Extrusion and Team Performance hero banners.
- Preserved the Dashboard's existing branded hero image and overlay.
- Standardized Planner and Extrusion sub-tab navigation backgrounds, active states and text contrast for light and dark mode.
- Improved section headings, helper text, form labels, placeholders and table text contrast in sub-pages.
- Added restrained hero entrance and sub-tab hover transitions, respecting prefers-reduced-motion.
- Cache-busted theme stylesheet to V4.2.0.

PRESERVED
- Existing application JavaScript and page functionality.
- Existing Supabase connection, SQL migrations and data model.
- Existing WIP, extrusion, packing, planning, outsource and Master Catalog data/features.
- Master Catalog Excel, PDF and Print buttons from V4.1.

CHECKS
- JavaScript syntax checked with Node.
- HTML duplicate IDs checked (none found).
- CSS brace balance checked.
- ZIP archive integrity checked.
- This is a source-level check; a live authenticated Supabase session and all interactive pages were not available for end-to-end testing.

DEPLOY
1. Extract the ZIP.
2. Upload every file inside v4work to the root of the existing AIS_Tracker GitHub repository, replacing matching frontend files.
3. Commit and push.
4. Open the website and hard refresh with Ctrl+F5.
