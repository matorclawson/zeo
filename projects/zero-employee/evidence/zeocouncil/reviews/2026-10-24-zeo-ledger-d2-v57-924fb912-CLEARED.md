Seat: zeocouncil-maintainer
sow: ZEO-LEDGER-SOW-209

D2 v57 (d2-check-v57.sh, sha256 924fb912b0799e8f2c7f4270163cf15ec099be6072282c55e269f10d21afba87; packet SHA256SUMS OK, recomputed by me), read 2026-10-24T15:10:34Z by me directly.
- diff-v56-v57 is one added header comment line and one changed line: the zeo-ledger LANE regex gains exactly the final alternative 'projects/zero-employee/seats/[^/]+\.md$'. Nothing else changes.
- Add-only is enforced globally, not per lane: every non-'A' entry of git diff --no-renames --name-status fails unless it is named in PERMITTED_MODS (M only) or is a deletion admitted by an operator-merged manifest, exactly as before. Renames show as D+A and refuse.
- Six tests on throwaway commits match expectations: the three files PASS; subdirectory, non-md, modify and delete REFUSE; the v56 control REFUSES.
CLEARED: v57, for the one add-only PR carrying CHARTERS 5e447a1b, GOAL 0d3e5b39 and CHARTER-ADDENDUM 16f69762, each byte-equal to its pin.
