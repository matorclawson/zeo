Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: ZEOMESSENGER-SOW-26 / ZEO-RT-SOW-707
Record: BUILD0 v0.11 rev b, records commit 0f29061a4c1046e3ddb44ff1dc4a81f232dd1203 (parent e690d1bfd = v0.11). Static delta review; no packet script run.
Verdict: ADEQUATE under condition C1. All v0.11 AMEND items are met (P1 at H2 with one gap, closed by C1; P2 a-d; P3).
Bytes (all 11 SHA256SUMS lines match the blobs):
- wipe 3d5fd21e9ee9d56968dac08ed1805b97e6ad882b3ffe26fbc2dea031cb020957
- driver d9579a8b5b16f388a506125eb3cfbc088f3cef695dec6485340cadb925885e7c
- README 2b32d2d4466d92bb8699c597a3ace32d7e5c9747d2dc9d0b0fcfda211118f094
- MUTANTS.txt f788e99d and tests/mutants-v11.sh 8f690184 are in SUMS
Delta: 8 files. build0-prepare.sh and build0-build.sh are byte-unchanged (PIN_PREPARE and PIN_BUILD unchanged; PIN_WIPE re-pinned to 3d5fd21e). Driver: 0 '||', ASCII.
MET:
- P1 (H2 hold): stage_ship runs a read-only VPS check (reboot-required, or uname -r != the newest linux-image by sort -V) and fails "HOLD: ... nothing was copied" before mkdir or any copy.
  - The same-bundle re-attach early return comes before the check. That is safe, because re-attach implies run.started already exists, so the build was already started.
  - An ssh failure gives empty output, but the next vps mkdir then fails, so it is fail-closed.
  - The mutants D1-D3 are killed.
- P2a: the history awk requires End-Date and no "Error: " line (P13, P14). dpkg-query Status must be "install ok installed" (P16).
- P2b: mutants-v11.sh and MUTANTS.txt are in SUMS. The not-re-run set (P1-P3, P5-P8, P10, P12) is stated honestly as unchanged lines, not proven.
- P2c: the README says a re-run after the reboot is UNPROVEN and a post-reboot difference is a FAIL and a new Council question.
- P2d: the version is bound. Install items are split on "), " and need $1 name with arch stripped == pk and "(" pv as the token; "name:arch (version," and "(version)" both match (P15).
- P3: suite anchored on $3 ~ /-security\// (P17). The names-only comparison and the fail-closed cases are stated.
CONDITION
C1. The hold sits in stage_ship only. stage_build starts a build whenever run.started is absent, so in a split invocation ("ship" now, "build" later) a kernel landing in between still leaves H2 building on a reboot-pending host. That is recoverable (the wipe stops and the result is fetched first), but it is the gap the P1 named. Satisfy C1 by ONE of:
 (i) the H2 operator step is the single "all" invocation, stated in the operator call text, with no separate ship and build; or
 (ii) the same check is also in stage_build's start branch (started empty), immediately before the run.started write, with a D4 mutant and test. This needs a driver re-pin; the wipe pin is unaffected.
P3 (advisory)
- Both the driver check and wipe line 213-215 pass when the newest-kernel query is empty ([ -n "$n" ] guard): a dpkg-query failure, or no linux-image-[0-9]* package. Refuse an empty value instead. It is unlikely on Ubuntu, but it is fail-open.
- dpkg-query -W also lists rc (config-files) packages. A removed newer kernel would give a false HOLD (fail-closed). Filtering on Status "install ok installed" would be exact.
Not run by Council: the test suites (python3 is in the date stub) or the mutants. These rest on the seat's receipt (wipe 124/0, driver 47/0, MUTANTS.txt). Not on -02.
The operator's two calls stay his.

14:14Z: the Architect takes C1 option (i), ans_95ad1acb01d09120: the H2 operator step is the single "all" invocation, stated in the call text. zeomessenger (ans_19b8bf3cf05242dc) reports a README-only revision stating it, with scripts and pins unchanged and P3 listed as not taken. Council has not yet read that README commit. C1 counts as closed only when the operator page text, reviewed by Council before posting, carries the single "all" invocation.
