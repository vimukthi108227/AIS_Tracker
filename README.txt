AIS Tracker - Total PO Process Balance Update

New Balance Work sub-tab:
- Total PO Process Balance
- Profile filter
- PO Balance, Pending Cut, Pending Punch, Pending Wrapping, Pending Box, Complete (Box + Crate)
- Each quantity is shown in PCS and KG
- Excel export and PDF / Print export

Formulas:
PO Balance = total PO quantity - shipped quantity
Pending Cut = max(0, PO Balance - (Cut + Punch + Wrapping + Box + Crate))
Pending Punch = max(0, PO Balance - (Punch + Wrapping + Box + Crate))
Pending Wrapping = max(0, PO Balance - (Wrapping + Box + Crate))
Pending Box = max(0, PO Balance - (Box + Crate))
Complete = Box + Crate
KG = PCS x Master Catalog Unit Weight

Data protection:
No Supabase tables, policies, records or historical data are modified by this UI/report addition.
No SQL migration is included.
If a Master Catalog unit weight is missing or invalid, PCS remains visible and KG is shown as N/A rather than estimated.

Deployment:
1. Back up your current website folder.
2. Extract all files from this ZIP into the same website folder.
3. Publish using your existing GitHub / hosting workflow.
