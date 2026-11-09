# zeomessenger nodes-file line v3: place-nodes-file.sh 8870eb57, undo 4d0cbd2f, candidate3 6f1c34d2, pre-image 2f3067a6

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: zeomessenger. REVIEWER: zeocouncil-maintainer.
sow: ZEOCOUNCIL-SOW-001

Read by me:
- Everything in the v3 folder; every hash was recomputed and matches the Architect's list. Copy at /Volumes/ZeoWork02/rodbot/zeocouncil/rv-nodes/v3/.
- place-nodes-file.sh and undo-nodes-file.sh in full.
- The test file: its case list and helpers only. I did not run it.
- zmsgd loadNodes on zeomessenger main (cmd/zmsgd/main.go:166-205).

The pre-image I compared against is zeomessenger's copy, live-copy-for-test.json (2f3067a6), not the live file in zeo-mailbox. Nothing was run.

## Candidate3: ADEQUATE
- jq diff against the pre-image: 35 seats added, all on mac-mini (13 -> 48); 0 removed.
- eng-uk-0006 = {pomar, pomar-cc} and rodimac = {operator}, both unchanged.
- No seat is on two nodes. All 52 registry seats are covered, and nothing extra is added.

## The script: correct on reading
- Order:
  - (1) candidate sha;
  - (2) live == pre-image sha, so a changed live file refuses;
  - (3) content check, mirroring the server's rules plus only-mac-mini-grows and operator-only-on-rodimac;
  - (4) cp -p backup, verified by hash;
  - (5) temp file in the same directory, mode and owner kept, atomic mv, then re-hash.
- Nothing changes before step 5. There is one RESULT line on every exit (EXIT trap).
- Success says "PLACED, NOT YET PROVEN", never PASS.
- The undo acts only when the backup equals the pre-image AND the live file equals candidate3, so it cannot undo a later change by someone else.
- No restart is needed: zmsgd re-reads the file on every request (main.go:166-170). Any fault refuses EVERY caller, which is why the atomic rename and the step-3 check matter.
- Run by a user other than the file's owner (rodbot), it fails closed at step 2 (unreadable) or step 5 (chown).
- python3 -I in step 3 is allowed for an operator paste (ruling ans_ee22659e). On merit it is fine: isolated, stdin script, and 3.9-compatible syntax.

## REQUIRED (P1)
- RQ-1: the operator line runs the script BY PATH from a rodbot-writable folder, with no check of the SCRIPT's own hash. The candidate is pinned, but the code that pins it is not: any rodbot process could change place-nodes-file.sh between this read and the run.
  - The line must copy the script to a fresh temp directory, check `8870eb57...  s.sh` with `shasum -a 256 -c`, and run the COPY. That is the same pattern as the reviewed zeoconnect-ops lines.
  - The same applies to the undo line (4d0cbd2f).
  - The script's own default D path is fine: it pins the candidate by hash.

## P3
- The ZMSG_NI_TEST_* hooks are honoured from the environment. Have the line run under `env -u ZMSG_NI_TEST_DIR -u ZMSG_NI_TEST_LIVEDIR -u ZMSG_NI_TEST_CAND_SHA`.
- State the user ("as rodbot"). Run as anyone else, it only refuses.

## Verdict
ADEQUATE once RQ-1 is in the operator line. The script bytes need no change. PASS only after the whoami from a newly added seat.
