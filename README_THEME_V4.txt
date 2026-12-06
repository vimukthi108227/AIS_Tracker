AIS TRACKER — V8.1 GLASSMORPHISM THEME UPDATE (THEME V4)

Theme selected:
- Modern Glassmorphism
- Light + Dark appearance toggle
- Smooth professional transitions and hover effects
- Theme choice persists in this browser using localStorage

What changed:
- Added theme-glassmorphism.css as a presentation-only override layer.
- Updated the existing header theme button to switch Light/Dark and remember the choice.
- Refreshed navigation, cards, KPI panels, forms, tables, modals and Outsource panels.
- Responsive refinements for smaller screens.
- Respects the operating system's reduced-motion accessibility preference.

Preservation:
- Existing index.html structure, script.js business logic, Supabase configuration,
  SQL migrations, and data tables are retained from V8.1.
- No Supabase SQL migration is required for this visual update.
- This package does not migrate, delete, or rewrite existing database data.

Deploy:
1. Back up your current GitHub repository.
2. Extract this ZIP.
3. Upload all files inside v4work to the repository root, keeping the same folder structure.
4. Commit and push to GitHub Pages.
5. Hard refresh the site (Ctrl+F5).
6. Use the moon/sun button near the header controls to switch appearance.
7. Theme choice is saved in the same browser.

Checks performed:
- Node JavaScript syntax check passed.
- HTML ID duplicate scan passed.
- Confirmed Supabase and Outsource code remains present.
- ZIP integrity checked after packaging.

Limitations:
- This is a local code/package validation, not a live browser test against your
  GitHub Pages deployment or Supabase project. Verify the pages and role access
  in the deployed site after publishing.
