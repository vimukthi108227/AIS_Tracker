AIS TRACKER THEME V4.1 — VISUAL REPAIR

This is an additive frontend repair on top of the supplied Theme V4 Plant Extrusion IN Edit/Delete build.

FIXES
- Restored the Extrusion Stock & PO Planning hero to a strong dark teal/green gradient.
- Fixed white-on-white low-contrast heading, description and eyebrow text in the Extrusion hero.
- Added a dark-mode-specific gradient so the hero remains readable in both colour modes.
- Added smooth, restrained entrance and hover transitions; respects prefers-reduced-motion.
- Removed a stray literal backslash-n that appeared beside the Plant Extrusion IN form.
- Updated the stylesheet cache-busting version to 4.1.0.

NO DATABASE CHANGES
- No Supabase schema, records, stock calculations, authentication, WIP, PO, packing or production data logic was changed in this theme repair.
- Plant Extrusion IN Edit/Delete functionality from the included V4 package is retained.

DEPLOY
1. Extract this ZIP.
2. Upload all files inside v4work to the root of the existing AIS_Tracker GitHub repository, replacing matching frontend files.
3. Commit and push.
4. Hard refresh with Ctrl+F5. If a browser still shows the previous CSS, close the old tab and reopen the site.
