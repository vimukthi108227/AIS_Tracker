AIS TRACKER V5.1 — OUTSOURCE DELETE + PAGE UNDO
================================================

CHANGES
-------
- Added Admin-only Delete action to OUT transactions in the Outsource Fabrication
  Tracker, matching the existing IN transaction delete action.
- Deleting an OUT row reduces the outstanding outside balance automatically.
- Safety validation prevents deleting an OUT row when received IN quantities
  would then exceed the remaining OUT quantity for the same profile/item/length.
- Added Undo registration for successful new Outsource IN/OUT entries.
- Added Undo restore after deleting an Outsource IN or OUT record.
- Expanded the existing per-page Undo button injection to production, outsource,
  extrusion IN, WIP, planning, crate planning and daily-plan pages.
- Added reversible Undo handling for Plant Extrusion IN, Profile WIP and
  Extrusion WIP entries.
- Applied a consistent navy / teal / emerald professional theme and refined
  table/action-button styling.

UNDO NOTES
----------
Undo is an in-session stack (up to 20 recent actions), consistent with the
existing AIS Tracker undo framework. The Undo button is enabled only when a
reversible action has been registered for that page during the current session.
After refresh or signing out, the in-session Undo stack is cleared. Admin role
is required. This is not a persistent audit/rollback facility.

DATABASE
--------
No SQL migration is required. No existing data is modified during the update.
Outsource delete/restore uses the existing outsource_records table and therefore
requires Supabase DELETE/INSERT permissions for Admin. Do not grant these to
Planner. Database RLS must enforce role permissions independently of the UI.

DEPLOY
------
1. Back up the current repository and Supabase.
2. Extract this ZIP and upload all files to the existing GitHub Pages repository.
3. Commit and wait for deployment.
4. Hard refresh with Ctrl+F5.
5. Test OUT delete, IN delete, Undo restore, OUT/IN balance validation, and
   the Undo button on each data-entry subpage.

VALIDATION
----------
JavaScript syntax and ZIP integrity are checked in the build environment.
Live authenticated GitHub Pages / Supabase end-to-end testing remains to be
completed after deployment.
