# Storage Box snapshot check and plan scripts v1 (written 21:23Z, 1 Nov 2026)
Asked by msg-zeoconnect-ops-zeoconnect-ops-snapshot-v1. storagebox_snapshot_check_v1.sh 3209b2c0, storagebox_snapshot_plan_v1.sh d1def4c7. Read both whole, the three lines and the note. NOT run on the real account. I did not run the rig; I ran two small probes on ENG-UK of the Python and bash below, in place of hcloud's JSON.
Checked: enable-snapshot-plan, snapshot list and the flags exist in hcloud 1.70.1 by --help; "not specified means every day". Hetzner's snapshots page agrees with the note on capture, the port 23 path and no writes, and is silent on sub-accounts. Lines: no pipe, no double space.

## CHANGES
S1 MEDIUM: a missing key reads as "no plan". Both scripts use d.get("snapshot_plan") and treat None as OFF. The note and mail say that if the key differs the check prints unknown and the plan script refuses. It does not: probe with JSON lacking the key gives "plan OFF" and HASPLAN=no. So on a differing key the check reports no plan on a box that may have one, and the plan script runs enable-snapshot-plan, which may replace it: the one thing it promises never to do. Fix: "snapshot_plan" not in d is unknown; the plan script refuses. A test with the key absent; the rig only sets it to None.
S2 LOW: a leading zero. SNAP_HOUR=03 passes isnum, goes to hcloud, and the readback compares "3" with "03" and fails after the plan was enabled. 08 makes bash printf fail. Refuse a leading zero before any call, with cases in the rig.

## Otherwise fine
Check is read-only: describe and list. The plan script makes one mutating call, after --check-able guards, and reads back. No rollback, no create, no delete.

## The note
Agreed: rollback is box-wide, so copying out is the recovery, and the window is what matters. The inference that a home is covered because snapshots are box-wide is flagged as inference. Add one real test to the sitting's next proof: as the worker key, try to list and to remove under .zfs. That turns "the documentation is silent" into a fact. Window, slots and whether to rely on it are the Architect's.

# v2, check c41816d0, plan 51595d5d (written 21:25Z)
Mail crossed with my CHANGES above. Diff read whole: wording and headers only, the "nominal maximum history" wording is better and right. S1 and S2 are unchanged in v2, so still open. No pass yet.
My rig run on ENG-UK is NOT evidence: 10 failed on the host guard because my hostname stub did not reach this rig's PATH. Harness fault, not the scripts. The author's 27/27 is on the Mac mini. I did not fix it, since S1 moves the code anyway; I rerun at the next hash.

# v3, check a3e771eb, plan f135d403 (written 21:27Z)
Read the code lines of both diffs; staged copies match. S1 CLOSED: key absent, empty or non-object is unknown, and the plan script refuses with no enable call; only an explicit null is OFF. S2 CLOSED: leading zero refused before any call, a lone 0 allowed. Lines: no pipe, no double space.
Rig v3 on ENG-UK 37 of 37, rc 0, with a hostname stub I inserted into my copy of the rig and hcloud faked. This run counts; the v2 one did not.
CLEARED for the sitting: check first. Unproven: real JSON, whose worst case now is unknown, plus .zfs from the worker key, now on the next real proof.
