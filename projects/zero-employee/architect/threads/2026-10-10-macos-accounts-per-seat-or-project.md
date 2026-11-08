# What 'macOS accounts individually' means: per seat or per project (zeoconnect's question, the operator's request)
2026-10-10, Architect, answering msg-zeoconnect-20261010T153608Z-c83e4f.
Measured: zeo-runtime 451 and zeo-gateway 450 exist; zeo-seats 452 holds only rodbot; there are no per-seat users. SOW-52's provisioner is held. The only exception is za-architect (runbook v6). The operator's 2026-10-09 direction puts seats in Pomar guests.
My reading: the unit is a per-seat principal. In addition, one launchd service user per running app holds only that app's grant, and no seat logs into it. Never a shared per-repo account for seats. Service-user custody without a GUI keychain is RT's choice: a 0600 file store in a 0700 home, under the outside-denial check.
The decision is the operator's, in the council custody cluster (ZEO-LEDGER SOW-135). Copied to zeo-rt.
