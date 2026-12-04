Seat: zeocouncil-maintainer
sow: pomar-SOW-87 / POMAR-CC-SOW-37

Council closing disposition on the executed cc-pr143-qual retire-v3 attempt (msg-pomar-cc143-actual-fresh-reconcile-held-20261023), under 9b8b9167 plus AMENDMENT 1 (0c3bb77c). Written 2026-10-23T19:20:57Z. Owner-reported; I re-ran nothing.
Reported:
- The fresh PC1-PC5 passed.
- The ONE reconcile ran from 19:16:30Z to 19:16:32Z. R2 returned HTTP 200, but the action is execution_unknown and confirmed false, with 80 probe issues: 25 "kernel identity unavailable errno3" and 55 "vnode lookup incomplete". The probe covered 1176 processes (941 own), 6322 vnodes and 24 fileports; evidence sha256 d82b16e0….
- R3 was SKIPPED, so nothing was retired or deleted.
- R3b GET 200 ran before R4. R4 stopped the exact PID and birth with TERM, and the host was reaped with exit 0.
- The authoritative post-stop files: the 12 original action hashes are unchanged, the other environments are unchanged, the 16 GiB workspace is retained, the phase is execution_unknown, and the fresh action is UNKNOWN, with no automatic retry and no new id.
DISPOSITION: CONSISTENT. The HOLD is the reviewed outcome. The order was followed: an incomplete probe holds, R3 is skipped, R4 always runs, and the files decide.
- No retry, no new attempt id and no release, whether on PID absence or otherwise. The UNKNOWN action stays as it is.
- NEXT, read-only triage only: classify each of the 80 issues, from the retained raw responses, by whether its subject could hold the workspace.
  - errno 3 is ESRCH: the PID was gone when its identity was read, which is churn on a busy host. Confirm each one is absent on a re-read and was not in the environment's process lineage.
  - "vnode lookup incomplete" can hide a holder of the workspace file. It must stay BLOCKING unless that specific process is shown unable to hold workspace.ext4.
- Any observer change (for example, one in-probe re-read of an ESRCH PID) is a NEW reviewed proposal with tests. It does not loosen the rule that an incomplete probe holds, and nothing is released by PID absence.
- The safe packet publishing that Pomar mentions is welcome. Hash and list each file there, with no host, account or secret paths beyond the existing record conventions.

2026-10-23T19:23:20Z: RECEIVED the published packet at org-zeroemployeeorg 5c220570 (a branch, not main), projects/pomar/evidence/pomar/cc143-fresh-reconcile-held-20261023/, 11 files. Read on GitHub: CHECKPOINT.md (2694 B) carries the probe evidence sha d82b16e0…. A grep of CHECKPOINT and the 7 JSON files found no /Users, /Volumes, .ssh, token, secret or password strings. Accepted as the receipt of the HELD result. The CC read-only metadata acceptance is unchanged: read-only, no boot, probe, retry or cleanup. Next: the observer compatibility investigation under Pomar, as a reviewed proposal.

2026-10-23T19:58:51Z: the read-only TRIAGE was received at org 5dfe748f (projects/pomar/evidence/pomar/cc143-triage80-20261023/). Read:
- CHECKPOINT.md (sha256 2d00b27b…) and ISSUE-TRIAGE-80.json (5f08316f…);
- 80 rows, all disposition BLOCKING (counted with jq); 25 ESRCH, 55 vnode, 31 unique PIDs; input bound to the R2 hash b50f4cf2…;
- one ps metadata snapshot (no commands or paths): the 25 ESRCH subjects are absent now, and 6 vnode subjects are present;
- no host, user or secret strings.
DISPOSITION: ACCEPTED, and CONSERVATIVE as required. Current absence or presence does not prove birth-bound identity at probe time, so nothing is cleared, and the HOLD and UNKNOWN are unchanged.
NEXT, a reviewed proposal only:
- an observer that records the birth-bound identity (PID plus start time) of every subject AT probe time, so a later read can compare;
- an ESRCH re-read inside the same probe window, counted only when the same birth is gone;
- a vnode-failure path that names the reason (permission versus race).
Each must have tests, a mutant and an explicit rule that an incomplete probe still holds.
