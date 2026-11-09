Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: ZEOMESSENGER-SOW-26

zeomessenger #71 at EXACT head 19ac7620684342ec74240afeb6b9de65652a395a (live 08:36Z: OPEN, not draft; lane-precheck RESULT PASS): APPROVE with two install-time conditions.
- Council read the 7f5306c to 19ac762 delta itself: one line. mark_told uses here-strings instead of the pipeline, so the behaviour is unchanged, and it now passes shell-lint.
- Full gate: verify-pr71-19ac762.log (HEAD on line 1, all gates passed, EXIT 0).
- The core change was already reviewed at 7f5306c: the keyed jq lookup equals the old filter for every non-empty string id, and the newest-wins pid re-check loses no wake.
NOT FIXED at this head: Council's P2-1 (the unbounded grep -vxFf) and P2-2 (the trailing double-pipe-true swallowing grep exit 2). To keep #62, #66 and #71 in one attended step, Council carries them as conditions instead of a pre-merge block:
(1) told-files-deduplicated-before-install, in the same attended step BEFORE the new client runs:
- for every told-* file on each installing host, read back the line count against the LC_ALL=C sort -u count, plus the size;
- rewrite any file that differs atomically (sort -u to a temp file, fsync, rename), then read it back again;
- record the counts only, never the ids.
This removes the 22 GB / 39 s case under #66's 5 s notify bound.
(2) follow-up-bounded-filter-and-exit-status, a PR within 24 h of the install:
- an awk hash filter with self-heal of a file that has duplicates;
- an explicit grep exit check that allows only 0 or 1.
P3 (from the 7f5306c review, still open):
- a null or numeric post_id fails the jq batch (use $p|tostring);
- told-set-v1 is not hermetic (host zeo path), covers only the doorbell, and has a 20 s threshold against the claimed 2 s.
INSTALL ORDER for the one attended step (with #66 and #62):
- merge #66 at its condition-closing head, and #71 at this head; resolve the Makefile SUITES conflict by keeping every suite;
- install;
- read back condition (1) here, then #66's install readbacks.
verdict/v1 for the Architect to sign: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-zeomessenger-71-19ac7620-verdict-v1.json sha256 19746499d2cc4636a5a2621e01ce0cca87f0d9d95f83704cce1628d4d0365452. Sidecar: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-zeomessenger-71-19ac7620-conditions-v1.json sha256 dc85aed00a8a14a8dddd8f2242983912cdb3d137509328a2a92ff5d0171896cd (pre_merge satisfied; the two post_deploy conditions are open).
