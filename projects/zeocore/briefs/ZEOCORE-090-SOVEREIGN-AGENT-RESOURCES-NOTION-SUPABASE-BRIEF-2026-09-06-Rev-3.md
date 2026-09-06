---
brief: zeocore-090-sovereign-agent-resources-notion-supabase
n: 03
slug: main-delivery-recovery-and-seat-return-brief
project: zeocore
genre: brief
created: '2026-09-06'
updated: '2026-09-06'
status: HELD
supersedes: ZEOCORE-090-SOVEREIGN-AGENT-RESOURCES-NOTION-SUPABASE-BRIEF-2026-09-06-Rev-2.md
prepared_by: 'Principal (zeocore), zcp2'
provenance: >-
  Continued under the Operator's repeated 2026-09-06 direction that Principal
  handle implementation while Zeocore Master and Sparring are unavailable and
  preserve sufficient evidence for their return. Fresh remote reads showed
  Resources PR #13 merged into a feature branch rather than main. Recovery
  heads and hosted checks were re-read after every base or head change.
---

# Zeocore 0.9.0 Resources showcase — main-delivery recovery brief

**Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HELD`

## Read this first on seat return

The catalog migration is on Resources `main`. The two integration resources are
implemented and green, but neither is on `main` yet. The active review surfaces
are now PR #16 for Notion and PR #14 for Supabase. Do not treat merged PR #13 as
Notion delivery: it merged into the migration feature branch after that branch
had already been merged to `main`.

| Concern | Current durable object | State |
|---|---|---|
| Zeocore 0.9 catalog migration | Resources PR #12, merge `0aa22c10df440ff0d9f156c2ff24904551a3a4f1` | shipped to `main` |
| Original Notion review | Resources PR #13, merge `726ae03f23513214037a9f39c9b3687e55ea2012` | merged to feature branch only; not delivered |
| Notion main recovery | Resources PR #16, head `39379b3690ffec0117cf40ce90eca1d872cfcab6` | green; review required |
| Supabase main delivery | Resources PR #14, head `209f99f5d419c5232d7df9de000cd3fcfee92a4b` | green; review required |
| Governance recovery record | org PR #553 | open; `zeo` required |

## What changed after Rev 2

Rev 2 stopped at three green stacked PRs and prescribed migration-first,
retarget-children-second delivery. While this Principal session was inactive:

1. PR #12 was independently approved and merged correctly to `main`.
2. An unrelated ZeoCreator resource landed on `main` through PR #15.
3. PR #13 was independently approved but merged into its unchanged migration
   branch base. Its green checks and merge were real, yet the Notion path was
   absent from freshly fetched `origin/main`.
4. That feature-branch merge also made sibling Supabase PR #14 conflict-dirty.

This is the paid failure: a platform's `MERGED` state answers whether a pull
request closed through a merge; it does not answer whether its content reached
the product trunk. Delivery requires checking the base before merge and checking
reachability plus expected paths from fresh `origin/main` afterward.

## Recovery actions completed

### Supabase

- Changed PR #14's base from the migration branch to `main`.
- Rebased its branch onto fresh `origin/main`.
- Resolved the only conflict in `examples/README.md` by preserving the newly
  landed ZeoCreator row and adding the Supabase row separately.
- Preserved the four Supabase resource files without redesign.
- Ran focused smoke, `make validate`, and
  `make check-all KEEP_GOING=1`; all eight projects passed.
- Force-updated the owned branch with an exact old-head lease.
- Confirmed fresh hosted `offline gate`, `install every project`, and `zeo`
  success at `209f99f5d419c5232d7df9de000cd3fcfee92a4b`.

### Notion

- Created a recovery branch from fresh `origin/main`; a merged PR cannot be
  retargeted.
- Replayed the original Notion implementation.
- Resolved the index-only conflict while preserving the ZeoCreator row.
- Preserved the four Notion resource files without redesign.
- Ran focused smoke, `make validate`, and
  `make check-all KEEP_GOING=1`; all eight projects passed.
- Opened Resources PR #16 directly to `main`.
- Confirmed fresh hosted `offline gate`, `install every project`, and `zeo`
  success at `39379b3690ffec0117cf40ce90eca1d872cfcab6`.

The base/head changes correctly dismissed earlier approvals. That is expected
and protective: neither old approval is evidence about the new review surface.

## Return sequence for Master and Sparring

1. Read org PR #553 and
   `projects/zeocore/sow/zeocore-resources-integration-showcase/zeocore-resources-integration-showcase-SOW-02-main-delivery-recovery.md`.
2. Review Notion PR #16 at exactly `39379b3`. Confirm its base is `main`, its
   diff is one resource plus one index row, and hosted checks remain green.
3. Merge PR #16 if accepted. Fetch fresh Resources `main` and verify the Notion
   resource path is present.
4. Re-evaluate Supabase PR #14 against that new `main`. If it moves, discard the
   current verdict, rerun hosted checks, and review the new exact head.
5. Merge PR #14 if accepted, verify both resource paths from `origin/main`, and
   run `make check-all KEEP_GOING=1` from a clean checkout.
6. File the post-merge closeout as the next SOW revision.

No live provider claim, credential operation, dependency addition, gate bypass,
or self-approval occurred during recovery. Principal handled implementation and
evidence continuity; independent acceptance remains visibly reserved for the
returning review seat.
