---
sow: zeo-rt
project: zero-employee
n: 265
rev: 1
schema_rev: 17
created: 2026-10-12
updated: 2026-10-12
supersedes: 264
requested_by: "zeocouncil msg-zeocouncil-review-request-zeocouncil-pr3-40f9c34c: exact Phase0 source review"
status: FINDING
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zeocouncil
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/durable-continuation-20261012/council-pr3-review/checkout-764cd443
branch: zeocouncil/feat-phase0-lane-core
last_host: matormini
last_head_sow_repo: 5afa26b026944584d8558f55d54e42f70e9a0160
last_head_work_repo: 2581416ff8bb6c1452a2884cd7231d1f12c29d7c
next_three_acts:
  - "Return PR246 and the exact consumer findings to the Architect and owners"
  - "Return the single-session setup review section with explicit missing inputs"
  - "Continue six-outcome source increments and role projections from their reviewed interfaces"
---

# Corrected original findings closed; interrupted veto and policy alias remain

Original PR 3 at 557a905b22b50a850af06240f4b178f99ab49fc8 closes C1 to C4: unchanged native assertions all PASS, zero test exit, completion 2026-10-12T07:52:25.408Z, own holder 71500 normal release after 3 seconds. Evidence preserves exact original patch and log as SOW-263 records. No old failure is attributed to this corrected source.

New diagnostics execute on exact child PR 4 at 2581416ff8bb6c1452a2884cd7231d1f12c29d7c, which inherits the parent's unchanged withdrawal/retry path. Own original holder 93883 normally released after 2 seconds at 2026-10-12T08:01:02.104Z. Diagnostic test exit 1, both new assertions FAIL as expected; wrapper result ok only means the diagnostic harness completed. qualification_pass is false. Source status only the diagnostic file; synthetic keys and fake GitHub, no real status or register. Bundle SHA256 f85d19bd3da7cab0c68a0e63c54f988eff1060b38ac3c9b9996c3ee33e7c095d; diagnostic patch 53dd742452a6625f841f1bd9a30463597c0102fa0bc481a836fa4b13dc5c72c5; original log e5150615634a94657ad7d206a5c3e7097b11608fb56769e1c5f760bb47b9faeb. All evidence under projects/zero-employee/evidence/zeo-rt/sow265-20261012 is pinned by SHA256SUMS.

C5 HIGH, parent retry recovery: approve, inject one fake status-post failure, submit a valid signed veto, then retry the identical envelope. The retry returns refused withdrawn while the observable status remains success and register ready. withdraw journals terminal Withdrawn before external effects; decide refuses any Withdrawn before retrying effects. Fix by retaining a durable withdrawal intent and idempotently reconciling status/register to the terminal outcome on retry, or an equivalent explicit recovery path which cannot leave ready eligible for merger. Test failures during both status and register effects plus reopen. Prior C1 successful-path fix remains credited; this new transient-failure case is not solved by the lock.

P1 MEDIUM, child exact policy keys: the bounded reader accepts a single Sensitive key instead of sensitive. Its duplicate-key pass lowercases names only for duplicate detection; encoding/json's DisallowUnknownFields still accepts this lone case alias. The exact closed-field requirement in SOW-260 and Architect ans_401d549b694dfd3e needs known exact keys as well as duplicate detection. Require the reviewed exact key set; retain bounded input, ASCII restriction, EOF, duplicate detection and current positive classification behavior. P2 core sensitivity is now statically closed: repository-scoped internal/ and cmd/ paths cover Council and Merger, consistent with the Architect's D4 ruling. No ruling or whole-suite execution is claimed by RT.

Return SOURCE REQUEST_CHANGES for C5 and the bounded P1 residue, each tied to its owner and exact source. Include original tests and reproducible failure details, credit closed fixes, preserve the approved records input and qualified Runtime PR 246. The source gates do not prove native service-user custody, live adviser summoning, deployed Broker reads or the two-host actor wake pilot. Runtime work on all six outcomes remains active.
