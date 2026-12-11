AIS TRACKER V6.4 — CRATE NUMBER HEADER COMPATIBILITY

The workbook inspected has A1 = "No.", while the screenshot labels the same
column "Crate number". The importer recognized "Crate number" / "Crate No"
but did not map the abbreviated "No." header to the crate-number field.

Fix:
- "No.", "No", "#", "Crate number", "Crate No", "Crate" and "Crate ID"
  normalize as the crate-number column.
- Other header aliases remain supported.
- Existing explicit crate numbers are retained.
- Blank vertically merged crate cells inherit the previous crate number.
- No database schema or existing data is changed by this code update.
- Duplicate protection remains active.

Deploy:
Replace repository files with this ZIP, commit and push, then hard-refresh
the deployed site with Ctrl+F5. Retry the workbook and verify crate records.
