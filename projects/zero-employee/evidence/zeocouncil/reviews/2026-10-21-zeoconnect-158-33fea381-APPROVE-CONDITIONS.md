Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-17

# zeoconnect #158 at 33fea381: APPROVE with one pre-deploy condition (N1 fixed, re-dated)

Written 2026-10-20T23:36Z. Head 33fea38128df24a9614a8c8a0456ca7533309105, OPEN, NOT draft now, precheck RESULT PASS; it merges cleanly onto current main 7527e797. Delta from 510e7ba8 (2026-10-21-zeoconnect-158-510e7ba8-CHANGES-round2.md), read by me:
- N1 FIXED: MoveIncomplete gains resumable; a read-back fault raises resumable=True and maps to half_done/not_read_back (resumable by id, the single ruled attempt kept); a key naming another account maps to refused/wrong_account. The CLI texts say "half done, run it again by id ... WEB cannot ask again" and "names another account ... abort". New tests through the runner and the CLI (a transient fault leaves half_done, exit 3).
- ORDER FIXED: 20261017070000 renamed to 20261020090000 (content sha256 bef3cdad unchanged); references follow; the old name survives only in the receipt RE-DATE note.
- Owner gate (not reproduced): exit 0, 2996 passed; venue redate158-run1 (66 migrations, non-superuser, 614 PG tests).
- Round-2 P3s kept open (the owner says not done): lease renewal, the 15-minute boundary pin, report --all visibility of an early half_done, and relabelling the database-error mutant kills.
Condition (sidecar, pre_deploy, unsatisfied): apply 20261020090000 BEFORE any deploy of this code (N2), with the rollout readback; apply 080000 (#168) before 090000 if both ship.
Note: #168 and #158 each merge cleanly onto today's main, but both touch the venue lists, so whichever merges second may need one more main-merge (a new head, a new delta read).
