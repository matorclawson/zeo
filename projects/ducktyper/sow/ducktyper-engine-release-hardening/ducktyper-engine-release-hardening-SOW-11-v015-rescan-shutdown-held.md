---
sow: ducktyper-engine-release-hardening
n: 11
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: HANDOVER
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
incarnation: 54f5ceeb
done_when: 'The Studio rescan lifecycle correction is on DuckTyper trunk, engine/v0.1.6 completes the tag-owned workflow at exit zero, its GitHub Release publishes, the immutable operations worktree is provisioned, and the fresh acceptance slate is routed to Operator eyes.'
restaufwand: 2
abweichung: RESOLVED-FORWARD
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: 'Operator release direction 2026-09-05'
branch: principal/dtp1/release-v015-rescan-incident-sow-11-20260905
depends_on:
  - 'sow: ducktyper-engine-release-hardening-SOW-10-font-release-name-normalization-held'
  - 'ruling: RULING-424'
issue_first: true
last_head_sow_repo: 55e7ba9b2843e9cd05d70afda0e6598986cfc491
last_head_work_repo: 4427363389f7532f5424ef53c78e94fe7be22f00
last_host: matormini-01.local
next_three_acts:
  - 'Operator merges DuckTyper PR #131 after its exact-head GitHub gate passes; Principal does not self-merge protected trunk.'
  - 'Principal verifies merge-tree identity, then cuts engine/v0.1.6 from the merged reviewed trunk and requires a green tag-owned workflow.'
  - 'Principal publishes the green GitHub Release, provisions the immutable v0.1.6 operations worktree, and renders the fresh acceptance slate.'
sow_worktree: /private/tmp/org-dtp1-release-v015-rescan-incident-sow-11-20260905
work_worktree: /private/tmp/ducktyper-dtp1-studio-library-rescan-shutdown-20260905
standdown_cause: HELD-ON-MERGE
standdown_ground: 'DuckTyper PR #131 is remotely durable and locally fully gated, but protected trunk requires an external exact-head merge before engine/v0.1.6 may be cut.'
supersedes: 10
ledger:
  - claim: engine-v015-immutable-red-unpublished
    state: PROVEN
    commit: ducktyper@2984a0a2ef7bbb432d5631f33cbf3c274b271f18
    check: 'Annotated engine/v0.1.5 tag object 958ac002cbb319d3db970f6e7f2b4f22d8ef6a20 is origin-durable and peels to reviewed trunk. Actions run 33944661404 failed at the complete repository gate; no GitHub Release was published.'
    gate: 'git ls-remote tag object and peel; Actions exact-run status; gh release absence'
  - claim: release-font-and-asset-boundaries-pass
    state: PROVEN
    commit: ducktyper@2984a0a2ef7bbb432d5631f33cbf3c274b271f18
    check: 'The v0.1.5 workflow passed exact tag checkout, annotated-tag restoration, immutable DuckTyper SVG asset materialization, release identity, and authenticated materialization of all 80 private brand fonts before entering the full gate.'
    gate: 'Actions run 33944661404 completed steps 1 through 10 green'
  - claim: studio-rescan-after-database-close
    state: FINDING
    commit: ducktyper@2984a0a2ef7bbb432d5631f33cbf3c274b271f18
    check: 'The real Compose smoke completed every browser route, then an already-started LibraryIndex.rescan reached #persist after server.stop closed SQLite. The retained stack ends at library.ts #persist with TypeError database connection is not open.'
    gate: 'Actions run 33944661404 retained failed log and compose evidence; not inferred from unit tests'
  - claim: rescan-lifecycle-correction-remotely-durable
    state: HELD
    commit: ducktyper@4427363389f7532f5424ef53c78e94fe7be22f00
    check: 'PR #131 tracks active rescans, refuses new scans after shutdown begins, and awaits active scans before LibraryIndex.stop returns. Its deterministic test blocks an actual filesystem read and proves stop cannot settle early.'
    gate: 'Remove-only-the-wait control is red; restored test passes; make composition-verify and make verify-ci exit 0; full pre-push gate exits 0'
  - claim: engine-v016-held-on-correction-merge
    state: HELD
    commit: ducktyper@4427363389f7532f5424ef53c78e94fe7be22f00
    check: 'CHANGELOG records v0.1.5 as immutable red and prepares v0.1.6. No successor tag exists or is authorized before PR #131 lands.'
    gate: 'Forward-only release sequence from merged reviewed trunk'
---

# DuckTyper engine release hardening SOW-11 — v0.1.5 rescan shutdown incident held on merge

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** HELD · **Lifecycle:** HANDOVER

## Outcome

`engine/v0.1.5` is a sound immutable tag and a red, unpublished release. Its
tag-owned run proved the repaired private font transport end to end: exact
identity, dedicated SVG assets and all 80 brand fonts passed. The full gate
then exposed a separate Studio lifecycle defect after every workspace test and
every real Compose browser route had succeeded.

`LibraryIndex.stop()` cleared a pending debounce timer and closed its watcher,
but did not account for a rescan already running. `server.stop()` therefore
could close the shared SQLite database while that rescan was still reading the
filesystem. When the rescan reached persistence, `better-sqlite3` correctly
refused the closed connection.

DuckTyper PR #131 fixes the lifecycle rather than suppressing the stack. Every
rescan is tracked from start through persistence, shutdown refuses new scans,
and `stop()` awaits the active set before the server may close SQLite.

## Hard-byte evidence

- `engine/v0.1.5` tag object:
  `958ac002cbb319d3db970f6e7f2b4f22d8ef6a20`, peeled commit
  `2984a0a2ef7bbb432d5631f33cbf3c274b271f18`.
- Actions run `33944661404`: identity, SVG assets and private fonts green;
  complete repository gate red at true exit 2; Release not published.
- Retained stack: `LibraryIndex.#persist` called `Database.prepare` after the
  connection closed, immediately after `compose-fixture-smoke: ok`.
- PR #131 exact head:
  `4427363389f7532f5424ef53c78e94fe7be22f00`.
- Deterministic regression: a blocked filesystem read keeps `stop()` pending;
  removing only the active-rescan wait makes the test red, restoring it makes
  the test green.
- Real private fonts materialized; `make composition-verify` exit 0;
  `make verify-ci` exit 0; full pre-push gate exit 0.

## Honest boundary

The failure class and repair are behaviorally proven, but PR #131 is not yet
on trunk. `engine/v0.1.5` is never moved, rerun into green, or published.
`engine/v0.1.6`, its attestation, operations worktree and fresh acceptance
slate remain HELD until external merge and merged-tree verification.

## Resume pointer

Merge DuckTyper PR #131 at exact head, verify the merge tree, and cut
`engine/v0.1.6`. Only its own green tag-owned run authorizes publication.
Coordination remains org issue #412. Returning Master and Sparring read SOW-08
through this successor before touching the release lane.
