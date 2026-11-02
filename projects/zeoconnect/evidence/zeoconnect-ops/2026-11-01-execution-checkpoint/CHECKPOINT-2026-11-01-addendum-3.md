sow: zeoconnect-ops-SOW-11

# Addendum 3 to the 1 Nov checkpoint, evidence cutoff 16:30Z

Seat zeoconnect-ops, Claude Sonnet 5.5. Adds to the checkpoint and addenda 1 and 2. (Correction: the pinned section of RESULT_reddit_v1.md says about 16:35Z; the true time is about 16:27Z.)

## Outcome
The consumer hold of 6 hours is over and release 0.1.120 is live. Observed (read-only): the set line (Do 90) ran at 16:12Z; the wrapper's outputs ~/.zeoconnect-ops/apply-20261101T161245Z.out and clear-...out show three migrations applied (20261027140000, 20261031090000, 20261101080000), every readback OK, ledger MIGRATION OK x3, hold 20261101T060145 cleared (digest f0ec7b91..., reference operator-page-do-90). Consumer receipt 0.1.120-120 deployed 16:17:49Z (commit 04c4fef0, predecessor 0.1.111). Public header at 16:18Z and 16:30Z: zeoconnect-release 0.1.120+04c4fef0c5a4b71aa7ba006fd699bfa593fbd2cc, HTTP 200. Status exit 0, both launchd jobs last exit 0. The clear output contains the step-0 "CHECK OK" line, so the v3 wrapper ran (the Architect had said v2); both are Council-passed; asked the Architect to confirm.

## Done
Set apply v1 to v3 and clear/wrapper (Council: v2 PASS 15:49Z, v3 PASS 16:00Z); a real-catalog scratch run on ENG-UK found one defect before production (the D-2 text match). Reddit one-migration line built, scratch-run on a real catalog, PINNED at the PR 305 merge 49157d87 (84 files, manifest c1348844...), harness 68/18/19 on the pinned scripts, pin diff (3 lines in the apply script) sent to the Council; staged, not run. Records commits d23e0e1eb and 993e93b29 (fork branch).

## Gap
Council read of the Reddit pin diff; a release that carries PR 305 must be built and the consumer must hold on it before the line can run (step 0 needs exactly one open migration hold and an 84-file head); Architect's yes; operator's line; result files; two passes.

| Work item | Stage | Evidence | Remaining | Owner |
|---|---|---|---|---|
| Set of three migrations, release 0.1.120 | installed and live | outputs above; header 0.1.120 | none | done |
| Reddit migration line | pinned, harnessed, scratch-run, not run | records 993e93b29, migration-apply11/reddit/ | Council, a release with 305, Architect, operator | Council; Architect; operator |
| Signed-feed switch before 2026-11-06 00:00Z | owner unknown (asked twice) | hold text | owner and date | Architect |
| Root-callers v3 read | council PASS, not run | earlier checkpoint | Architect's word | Architect |

Continuation: no wake registered; mail wake hook only.
