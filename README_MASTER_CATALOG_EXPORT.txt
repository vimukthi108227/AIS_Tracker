AIS TRACKER — MASTER CATALOG EXPORT UPDATE

Added three export actions to the Master Inventory Catalog page:
- Excel: downloads the full Master Catalog as an .xlsx file (with the existing Excel-compatible fallback).
- PDF: creates an A4 landscape PDF report using the existing PDF export engine.
- Print: opens a clean print layout with all Master Catalog rows and columns.

The exported report includes Profile Code, Item Code, Material Code, Cut Length, Extrusion Length, Unit Weight, PCS per Box, and the current Cut, Punch, Wrapping, Box and Crate stock quantities. Rows are sorted by Profile, Item Code and Cut Length.

No Supabase schema, database records, authentication, production logic, stock calculations or existing data were changed. Existing V4.1 theme and modules are retained.

Deploy by extracting the ZIP and uploading all files inside v4work to the root of the existing AIS Tracker GitHub repository, replacing matching files. Commit and push, then hard-refresh the site (Ctrl+F5).
