AIS TRACKER V8.1 — OUTSOURCE FABRICATION TRACKER

Included:
- Production > Outsource tab.
- Admin-only data-entry form; Planner and other roles can view saved records.
- Allowed profiles: 1038 and 1049.
- Date, IN/OUT, gate pass number, outsource location, profile, item code, length, PCS quantity and note.
- Item code is filtered by selected profile; length is populated from Master Catalog after item code selection.
- Separate IN and OUT transaction tables.
- Profile + item code + length summary with sent, received and balance quantities.
- Total OUT, total IN, net at outsource, and record count.
- Additive Supabase table migration; no existing production, WIP, stock, packing, PO or history data is altered.

INSTALLATION
1. Back up the current GitHub repository and Supabase database.
2. In Supabase SQL Editor, run supabase_outsource_records_v1.sql once.
3. Extract the ZIP. Upload the contents of v4work to the root of the existing AIS_Tracker GitHub repository, replacing the matching frontend files and retaining all included image assets.
4. Commit and push to the GitHub Pages branch.
5. Open https://vimukthi108227.github.io/AIS_Tracker/ and hard refresh with Ctrl+F5.
6. Log in as Admin, open Production > Outsource, test one OUT record and one matching IN record. Confirm the summary balance is OUT minus IN.
7. Log in as Planner and confirm the page is visible but the entry form is hidden.

DATA / PERMISSIONS NOTE
This application currently uses its existing client-side role selection with the Supabase publishable key. The migration grants SELECT and INSERT to anon/authenticated to match that access model. The UI hides entry controls from non-Admin roles, but client-side role hiding is not a server-side security boundary. For strict database-enforced Admin-only insertion, the application must move to verified Supabase Auth roles/RPC or an Edge Function before production use.

VALIDATION
- JavaScript syntax and package integrity are checked during packaging.
- A live Supabase/GitHub Pages end-to-end test cannot be performed from this build environment.
