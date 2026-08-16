---
sow: quackverse-contracts-media-fix
project: quackverse
rev: 3
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 1
status: FINDING
lifecycle: RECON
done_when: "n/a - RECON, not a WORKING artifact"
restaufwand: 0
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 281259f3
issue_first: true
requested_by: "RULING-241 (chain-archaeology program) via the ARCHAEOLOGY Master, spawned as a zeo-fact-finder seat against project quackverse, stream contracts-media-fix. This variant is RECON-ONLY: the chain is already board-visible RESTING/SHIPPED, so no stub is filed and no status changes."
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    gate: "grep -n 'Redirects are not guarantees' projects/quackverse/sow/master/master-SOW-2-execution-kanban-rev3.md"
    check: "grep -n 'Redirects are not guarantees' projects/quackverse/sow/master/master-SOW-2-execution-kanban-rev3.md -> hit at line 16 (the true origin of a phrase this chain attributes to RULING-117, which does not contain it - see 3c below)."
---

# RECON — `quackverse-contracts-media-fix` chain archaeology (SOW-02, n:2)

> Seat: `contracts-media-fix-archaeology` (little-Claude FACT-FINDER, RULING-241). RECON-ONLY
> variant: this chain is already board-visible `RESTING`/`SHIPPED` — no stub filed, no status
> changed. This document RECORDS what the chain contains; it decides nothing.

## 0. Chain inventory

**1 file on disk**, `quackverse-contracts-media-fix-SOW-01-slicedclipdata-retired-never-built.md`
(`n: 1`), currently `rev: 2`. Birth order (`git log --diff-filter=A`):

- `36d7c41` 2026-08-15 — genesis, `rev: 1`, `lifecycle: EXECUTION`, `supersedes: none`.
- `2c46ba6` 2026-08-15 — same file, edited **in place** to `rev: 2`, `lifecycle: DECISION-RECORD`,
  `supersedes: 1`, three `gate:` fields added. `git diff 36d7c41 2c46ba6 -- <file>` shows the
  change is confined to the frontmatter (`rev`, `supersedes`, `lifecycle`, three `gate:` lines) and
  one new "Rev 2 note" paragraph in the header — sections A-G of the body are byte-identical.

`zeo --inbox quackverse-contracts-media-fix`: 1 document, 0 open / 0 answered-by-ruling / 0
resolved / 0 by-supersession. `learnings/quackverse-contracts-media-fix/` does not exist — no
diary for this stream prior to this recon.

**Genre:** this file is a schema-era SOW (`schema_rev: 17`, full frontmatter, ledger) — not a
pre-schema chain. Genre-first reading was unnecessary here; it is a SOW by its own declaration.

## 3a. DoD — first stated vs. last claimed

**First stated** (SOW-01:44-49, and `done_when` at SOW-01:12): resolve
`quack-core/tests/test_contracts/test_capabilities.py`'s `ImportError: cannot import name
'SlicedClipData' from 'quack_core.contracts'` collection error, sorting DELETE-vs-REWORK per
SOW-37/RULING-118's discipline, **without touching the other four files** in `test_contracts/` or
any other cluster's scope. `done_when: "pytest quack-core/tests/test_contracts --collect-only
shows 0 errors"`.

**Last rev claims** (SOW-01:157-164, ledger claim `media-test-classes-retired-...`, SOW-01:35-39):
"Cluster D: SHIPPED, `restaufwand: 0`... `test_contracts` collects clean end to end", 59 tests
collected, 0 errors (was 55 + 1 `ImportError`).

**Re-verified this session against `quackverse` `main` (HEAD at recon time, work_worktree
`/Users/rodbot/code/zeroemployeeorg/quackverse`):**
- `git log --all --diff-filter=A --name-only -- '*contracts/capabilities/media*'` → zero hits
  (matches the claim).
- `grep -rln 'SlicedClipData\|SliceVideoRequest\|TranscribeRequest' quack-core/src` (excluding
  `contracts/`, `tests/`) → zero hits (matches the claim).
- `quack-core/tests/test_contracts/test_capabilities.py` → `grep -n "class Test"` shows only
  `TestDemoCapabilities` (line 38); `TestTimeRange`/`TestSliceVideoModels`/`TestTranscribeModels`
  are gone, matching the claim.
- Did not re-run `pytest --collect-only` directly (no `pytest` module in this session's
  interpreter); the structural greps independently corroborate the same disposition the ledger
  claims. DoD is met by the tail's own evidence and by this session's independent re-check.

## 3b. Dropped ideas (raised in one rev, absent from the next)

**None found.** The only rev-to-rev delta in this chain is the `36d7c41` → `2c46ba6` in-place
edit, and `git diff 36d7c41 2c46ba6 -- <file>` (cited above) shows it is a pure schema-compliance
fix (invalid `lifecycle: EXECUTION` enum → `DECISION-RECORD`, missing `gate:` fields added) — zero
content, disposition, or evidence changed between rev 1 and rev 2. There is no second `n` in this
chain to diff against, so 3b's cross-rev-idea-loss check has nothing further to apply to.

**Adjacent finding worth recording (not a dropped idea, a process irregularity):** rev 1
(`36d7c41`) was already pushed to shared `main` before the schema defect was caught, and rev 2
(`2c46ba6`) then **edited the same file in place** (same `n: 1`, same filename) rather than filing
a new incremented file per CLAUDE.md §5 ("Never rewrite or edit a script or a SOW in place... a
changed artifact gets a NEW file with an incremented, unique name"). The SOW's own Rev-2 note
(SOW-01:51-59) invokes "doctrine's append-don't-revert" to justify this, but append-don't-revert
as written names the practice of pointing an OLD file at a NEW one via `supersedes:` — not editing
the old file's bytes directly. Contrast the sibling `fs-test-suite-fix` chain, where a rev-2 change
was filed as a wholly new file (`SOW-02...md`, `n: 2`, `supersedes: 1`) rather than an edit to
`SOW-01...md`. Recorded, not adjudicated — a ruling question, not a finding this seat resolves.

## 3c. Claims asserted without a check (or whose citation doesn't resolve)

1. **Ledger `commit: quackverse@f4c9e717`** (SOW-01:27,33,37, all three ledger claims) **is not
   reachable from any ref in `work_repo` at recon time.** Verified in `quackverse`:
   `git branch --all --contains f4c9e717` → empty; `git tag --contains f4c9e717` → empty;
   `git merge-base --is-ancestor f4c9e717 main` → not an ancestor. The commit object itself still
   exists (`git cat-file -t f4c9e717` → `commit`), but only by chance of not-yet-garbage-collected
   retention, not via any live branch or tag. The equivalent work DID land on `main`, under a
   **different SHA**, `281259f3` (same commit message, `git diff f4c9e717 281259f3 --
   quack-core/tests/test_contracts/test_capabilities.py` → empty diff, and
   `git merge-base --is-ancestor 281259f3 main` → is an ancestor). The SHIPPED claim's substance
   holds; the literal commit citation in the ledger does not re-resolve by any ref-based means a
   later reader would normally use.
2. **"Per RULING-117's own 'redirects are not guarantees' standard"** (SOW-01:153) does not
   resolve against `RULING-117`'s own text: `grep -n "redirect"
   projects/quackverse/ruling/RULING-117-the-fix-was-already-ruled-and-never-applied.md` → zero
   hits (168-line file, checked in full for "remote"/"origin"/"repo"/"git@" too — none of it is
   about the git remote). The phrase's actual origin is
   `projects/quackverse/sow/master/master-SOW-2-execution-kanban-rev3.md:16`: "Redirects are not
   guarantees — a stream should update origin to the canonical ducktyper-ai/quackverse URL when
   convenient." Two sibling chains repeat the same "per RULING-117" attribution verbatim
   (`fs-test-suite-fix` SOW-02:353, SOW-03:297; `fs-internals-fix` SOW-01:216) — the mis-citation
   is not unique to this file, it appears to have propagated across streams.

## 3d. Open questions answered in prose

None found. The one live open question in the chain — whether `sovereignagents/quackverse` and
`zeroemployeeorg/quackverse` are the same repo via GitHub's org-rename redirect (SOW-01:150-152) —
is explicitly presented as unverified speculation ("may already refer to...") and explicitly NOT
answered or acted on; see 3e.

## 3e. Blocked / held / deferred items, and ruling status

1. **Remote-redirect canonical re-point** (SOW-01:147-155): push printed "This repository moved.
   Please use the new location: git@github.com:zeroemployeeorg/quackverse.git." Flagged, not
   fixed, "for the operator/Master to reconcile if a canonical re-point is due." `zeo --inbox
   quackverse-contracts-media-fix` shows 0 open / 0 answered-by-ruling — no ruling has landed on
   this. Re-checked this session: `git remote -v` in `quackverse` still shows `origin` as
   `git@github.com:sovereignagents/quackverse.git` — **unresolved, still in the state SOW-01 left
   it.**
2. **`test_artifacts.py` fixture gap** (SOW-01:123-129,162-164): 4 pre-existing failures from a
   missing `test_contracts/fixtures/` directory, explicitly named as foreign/out-of-scope,
   "recorded for whoever owns them." Not routed to a ruling. **Since resolved by another stream**:
   `quack-core/tests/test_contracts/fixtures/` now contains 4 JSON files
   (`artifact_ref_local.json`, `artifact_ref_s3.json`, `manifest_error.json`,
   `manifest_success.json`), added by commit `a5ad7be0` 2026-08-16, "test-fix-contracts: add
   missing test_contracts fixtures directory, unblocks 4 test_artifacts failures" — landed the
   day after this chain's genesis, under a different stream.
3. **ANN*/E501 lint backlog** (SOW-01:137-138): explicitly named as Cluster F's charter
   (`quackverse-lint-mypy-backlog`) per RULING-228 s4, not this stream's scope and not held here —
   already routed at genesis, not an open item for this chain.

## Self-check note

Every citation above was re-grepped this session against the live chain file, the live
`quackverse` `main` worktree, and `RULING-117`/`RULING-228`/`master-SOW-2`'s own text (paths
given inline). This RECON changes no status on the underlying `quackverse-contracts-media-fix`
chain: it remains `SHIPPED`/`RESTING` on the board, per this task's variant instructions.
