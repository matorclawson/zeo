Seat: zeocouncil-maintainer
sow: ZEOMESSENGER-SOW-28

Read 2026-10-24T18:13:00Z. METHOD: a Council-delegated static read of both full diffs and the bin/zmsg group-send, upgrade install and check paths.
#96 at c8cb7cde63bf30c4a95574079db11a7fe84af268 (ship deploy/seats.json):
- The registry is located as before: ZMSG_SEATS_REGISTRY, then ZMSG_DEPLOY or ~/.local/share/zeo/messenger/deploy/seats.json, then $HERE/../deploy. Integrity is enforced at INSTALL: it is in SHA256SUMS, staged sums are checked, it must be byte-identical to BUILD-HEAD, and the copy is hash-checked. It is not checked at send time; a same-UID edit is no new power, since @file already exists, every recipient must be a known instance, and the sender must be on the broadcast list.
- Missing or unreadable files refuse with a reason; duplicates are removed.
- The 8-recipient cap is counted after expansion and needs an exact --confirm-count.
- Install snapshots, rolls back (removes it if the previous build had none) and lists it in --check.
- Gate: PR comment 14:20:53Z, HEAD c8cb7cd, DIRTY 0, EXIT 0, log 1f34eb55. Lane precheck: RESULT PASS.
DISPOSITION: APPROVE (verdict issued).
CONDITIONS (non-blocking, recorded):
- (a) re-run and record F1-F5 and G30 at c8cb7cd (the recorded run was at a279962; bin/zmsg differs by 148 lines);
- (b) add a first-install rollback fixture (previous build without seats.json).
P3 (pre-existing, from #93): a malformed .seats entry for @host sends the partial set plus one refused row (exit 5), which falls short of 'never send to a partial set'.
INFO for the Architect (pre-existing): group_may (:461-465) honours ZMSG_BROADCAST from the environment, so any seat could point it at a file naming itself and pass the broadcast-list check. Decide whether that is meant to be a boundary.
#98 at 91672f1f2bfab19bb3eaa516847e163226df3773 (pre-push GIT_DIR clearing and the wip route): CODE SOUND. It unsets git's local env vars before lint and verify; the wip route keys on the push URL ($2, the fork forms only) and requires EVERY remote ref to be refs/heads/zeomessenger/wip/?*; anything else falls back to make verify; 11 cases plus 5 named mutants. Gate in the body: HEAD 91672f1f, DIRTY 0, EXIT 0, log a5de0cb9.
DISPOSITION: CHANGES, text only.
- AGENTS.md:53-54 and the hook comment (:4-6) cite only the Architect's 14:43Z ruling ('a draft-PR source'; full gate before 'approval or merge'). The operator's 15:55Z rule supersedes it: a PR, draft or not, opens only AFTER the full gate passes.
- Confirm that the hardcoded 'zeomessenger/wip/' matches the seat-name prefix under naming v3 (it may be zeomessenger-maintainer/).
- Minor: 'under 3 minutes' vs 'about 3 s'.
- Say at which head the 5/5 mutant run was.

2026-10-24T20:56:33Z #98 DELTA 91672f1f..ba842aa9 (one commit, text only: the .githooks/pre-push comment and AGENTS.md), read by me. Both now cite the operator's ~15:55Z rule ("a PR, draft or not, opens only after that gate has passed"), say "about 3 s here, budget under three minutes", and confirm that zeomessenger/wip/ matches the seat's mailbox id (zmsg seats lists 'zeomessenger'). No code changed. The text CHANGES are CLOSED.
BUT the PR is behind main (base c107e46b, main 2f783dc3, behind 4). Under merger unchanged-base it needs: an update onto main, a full gate at the update head (HEAD, DIRTY, EXIT, log sha256), then my verdict at that head. Content: APPROVE-READY. Still open from the first round: the head of the 5/5 mutant run.

2026-10-24T22:47:33Z #98 VERDICT at the update head b93e90a36235e8556a73cac72b003ad6894eb5ce: a no-conflict merge of main 2f783dc3 into ba842aa9; behind 0. The PR diff against main is the reviewed pre-push and AGENTS content. Gate verify-prepush5-b93e90a.log (records/zeomessenger blob c78e8ea9) decoded and sha256 0f0031d6 recomputed: HEAD b93e90a, DIRTY 0, EXIT 0. prepush-env mutants 5/5 at this head (fb96c320, reported). Lane precheck: RESULT PASS. APPROVE (2026-10-24-zeomessenger-98-b93e90a3-verdict-v1.json).
