---
sow: containment-proof-step2-regression
n: 1
rev: a
schema_rev: 17
project: ducktyper
genre: sow
status: SHIPPED
lifecycle: DECISION-RECORD
created: '2026-09-01'
updated: '2026-09-01'
supersedes: null
requested_by: "dtm4 (binding master-ducktyper-dtm4-20260901-1948), citing cover-containment-SOW-04's own third finding (proof-step-2 has no permanent regression test)"
seat: containment-proof-step2-regression
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-dtm4
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-containment-proof-step2-regression-20260901
branch: master/dtm4/session-20260901
last_head_sow_repo: d534f884f5548ac0777297733410a59ab950f5de
last_head_work_repo: b314417a4d566bd3b0cd175684b6f8694765c312
last_host: rodbot-local
issue_first: true
binds: []
restaufwand: 1
done_when: "PR 90 against ducktyper main is open and CI-visible, sow-lint passes this file, this file is committed and pushed on the SOW branch"
ledger:
  - claim: worktree-cut-fresh-from-origin-main-not-shared-checkout
    state: SHIPPED
    commit: ducktyper@b314417a4d566bd3b0cd175684b6f8694765c312
    check: "git worktree add /private/tmp/ducktyper-containment-proof-step2-regression-20260901 -b test/containment-proof-step2-regression-20260901 origin/main, base verified at d5690caaabbaf27b89aad30c18a9c06115b995fb against a fresh git fetch of origin/main before cutting. Confirmed distinct from /Users/rodbot/code/zeroemployeeorg/ducktyper (the shared checkout named as a hazard) by pwd assertion on every command."
  - claim: permanent-regression-test-committed-green-at-trunk
    state: SHIPPED
    commit: ducktyper@b314417a4d566bd3b0cd175684b6f8694765c312
    check: "cd /private/tmp/ducktyper-containment-proof-step2-regression-20260901 && npx vitest run packages/covers/src/comicCover/declaredSupportGeometryRegression.test.ts -> TRUE EXIT 0, 3 tests passed. Also present and green inside the full package run (npx vitest run from packages/covers: 44 files, 693 tests, TRUE EXIT 0) and inside the full mandated gate (see gate claim below)."
  - claim: red-control-reproduces-dtm3s-exact-injection-shape-and-fails-on-it
    state: FINDING
    commit: self
    gate: "reproduce cover-containment SOW-04's own dtm3 injection (hero-spotlight 9x16 subject band y 0.16 -> 0.30 in legalPlan.ts, supportedAspects left untouched) against the NEW permanent test, not merely the pre-existing suite"
    check: "Working-tree edit to packages/covers/src/comicCover/legalPlan.ts (subject: {x:0.15,y:0.16,...} -> {x:0.15,y:0.3,...}), then npx vitest run on declaredSupportGeometryRegression.test.ts + legalPlan.test.ts: 2 files failed, 2 tests failed / 24 passed. The new test's real-geometry sub-test failed with 'expected false to be true' at the assertComicCoverLayoutLegal(plan.descriptor).legal assertion; direct re-run via tsx confirmed the exact failure reason: [{\"reason\":\"TITLE_SUBJECT_COLLISION\",\"detail\":\"run \\\"title\\\" (title) intersects occupied box \\\"character\\\" (subject) after dilation.\"}] — byte-identical reason code to dtm3's own SOW-04 finding. The pre-existing 'the hero-spotlight 9x16 descriptor is declared supported' assertion stayed GREEN throughout, confirming the required contrast (declaration unaffected, geometry gate alone catches the regression)."
  - claim: restoration-byte-exact-and-full-suite-regreen
    state: FINDING
    commit: self
    gate: "SOW-04's own restoration discipline: sha256 identical, diff empty, full suite re-green after undoing the diagnostic injection"
    check: "sha256 of legalPlan.ts before injection: 46409e645b9843511c6901ae8fb24e716ee85e750491569251f4531a5c8a9b43 (byte-identical to the hash dtm3 recorded in cover-containment-SOW-04, confirming the same restored starting state). After edit+restore: identical hash 46409e645b9843511c6901ae8fb24e716ee85e750491569251f4531a5c8a9b43. git diff -- packages/covers/src/comicCover/legalPlan.ts: empty. git status --short -- packages/covers/src/comicCover/legalPlan.ts: empty. Re-run after restoration: targeted 4-file suite 52/52 green; full @sa/covers package 44 files / 693 tests green, TRUE EXIT 0 both times."
  - claim: mandated-gate-run-to-completion-full-depth-pin-zero
    state: SHIPPED
    commit: ducktyper@b314417a4d566bd3b0cd175684b6f8694765c312
    gate: "make verify-full (this repo's own mandated gate, CLAUDE.md s10)"
    check: "TRUE EXIT captured directly to a file via 'make verify-full > log 2>&1; echo $? > exitfile' (never through a pipe): 0. First attempt read TRUE EXIT 2, root-caused to a worktree-provisioning gap (missing .env symlink per RULING-261, make doctor's SA_MEDIA_ROOT check failing) unrelated to the test itself; fixed by symlinking .env from the main checkout, then re-run to completion. Full-log enumeration (not marker-grep) over the 3148-line log: 37 Test Files summary blocks, 36 passed / 1 skipped (an empty-test workspace), zero occurrences of 'N failed' with nonzero N anywhere in the log. Two lines matched a naive Error/failed grep; read in context both are stderr console output from a test deliberately exercising a degraded-failure code path (narrate-code-process-event.test.ts, 7/7 passed), not a real failure. Sum of every 'N passed' test count across all workspaces: 3940 tests passed. The new file is confirmed present and green inside this exact run: 'src/comicCover/declaredSupportGeometryRegression.test.ts (3 tests) 37ms' at log line 1483."
  - claim: pr-opened-against-ducktyper-main
    state: SHIPPED
    commit: ducktyper@b314417a4d566bd3b0cd175684b6f8694765c312
    check: "gh pr create --repo rodriveracom/ducktyper --base main --head test/containment-proof-step2-regression-20260901 -> https://github.com/rodriveracom/ducktyper/pull/90, confirmed open, head commit b314417a4d566bd3b0cd175684b6f8694765c312, base main"
---

# containment-proof-step2-regression SOW-01 — proof-step-2 permanent regression, shipped

**Created:** 2026-09-01 · **Last-updated:** 2026-09-01 · **Status:** SHIPPED

## 0 — Charter

dtm4 chartered a permanent regression test pinning cover-containment
SOW-04's own third finding (Master's adversarial verification of the
containment packet): declared `supportedAspects` support for an aspect
must never be treated as legality — the real, geometry-aware planned-
legality gate (`comicCover/legalPlan.ts` + `coverFrame/gate/
assertCover.ts`'s `assertComicCoverLayoutLegal`) can still refuse a
design that has declared support, and no committed test in the repo
pinned that composition before this stream. dtm3's own SOW-04 proved
the gap BY INJECTION — pushing hero-spotlight's real 9x16 subject band
from `y:0.16` to `y:0.30`, leaving `supportedAspects` untouched, and
watching the pre-existing "hero-9x16" test go RED while the "declared
supported" test stayed GREEN — then restoring. That injection was
evidence filed in a SOW, not a committed test. This SOW makes it one.

## 1 — What shipped

`packages/covers/src/comicCover/declaredSupportGeometryRegression.test.ts`,
committed at `ducktyper@b314417a4d566bd3b0cd175684b6f8694765c312` on
branch `test/containment-proof-step2-regression-20260901`, cut from a
fresh worktree at `origin/main`'s own `d5690caa` (NOT the shared
`/Users/rodbot/code/zeroemployeeorg/ducktyper` checkout, named in
charter as a two-seats-one-worktree hazard).

Three tests:
1. Runs the REAL production `planHeroSpotlight` against hero-spotlight's
   REAL committed 9x16 geometry and the REAL `COMIC_COVER_DESIGN_METADATA`
   row, asserting BOTH the DECLARED_SUPPORT half
   (`assertDesignSupportsTarget`) and the PLANNED_LEGALITY half
   (`assertComicCoverLayoutLegal` on the planner's own descriptor) in one
   place. This is the one whose RED control required temporarily
   reproducing dtm3's exact injection on disk (see ledger).
2. A hermetic fixture-only control (same discipline
   `assertComicCoverLayout.test.ts`'s own `baseline()`/`withRun()`
   pattern already uses): a synthetic design that declares 9x16 support
   with a synthetic descriptor reproducing the exact collision SHAPE of
   dtm3's injection (subject band pushed to the real corrupted `y=0.30`,
   title band at the real `y=0.62`) — proves the composition without
   depending on hero-spotlight's own band constants staying fixed, and
   needed no production-file mutation to prove RED (the corruption is
   test-scope data by construction).
3. A sanity control: the SAME hermetic fixture at the real, uncorrupted
   `y=0.16` is legal — proving test 2 fails BECAUSE of the y-shift, not
   some other mismatch in the hand-built descriptor.

**TEST-ONLY, verified.** `git status --short` immediately after the
RED-control restore showed only the untracked new test file — zero
trace of the diagnostic `legalPlan.ts` edit survived. No production
file, constant, or design definition was permanently changed. No
`supportedAspects` array was added to.

## 2 — The RED control (why this test is load-bearing, not decorative)

Reproduced dtm3's own SOW-04 injection verbatim: `legalPlan.ts`'s
`planHeroSpotlight` 9x16 `subject` band `y: 0.16 -> 0.30`,
`supportedAspects` untouched. Ran the new test file plus the pre-existing
`legalPlan.test.ts`:

```
❯ declaredSupportGeometryRegression.test.ts (3 tests | 1 failed)
  × hero-spotlight's REAL 9x16 geometry: ... both halves checked ...
    → expected false to be true
  ✓ hermetic fixture: declares 9x16, uncorrected geometry -> refused
  ✓ hermetic fixture: corrected geometry -> legal (sanity control)

❯ legalPlan.test.ts (23 tests | 1 failed)
  × 001 / instagram-story(9x16) / hero-spotlight — THE hero-9x16 dependency
    → expected false to be true
  ✓ the hero-spotlight 9x16 descriptor is declared supported   <- stayed GREEN
```

Direct re-run confirmed the exact failure predicate:
`{"reason":"TITLE_SUBJECT_COLLISION","detail":"run \"title\" (title)
intersects occupied box \"character\" (subject) after dilation."}` —
byte-identical reason code to dtm3's own finding. The "declared
supported" assertion never moved. That contrast — declaration GREEN,
geometry RED — IS the composition this SOW pins permanently.

## 3 — Restoration proof

`sha256` of `legalPlan.ts` before the injection:
`46409e645b9843511c6901ae8fb24e716ee85e750491569251f4531a5c8a9b43` —
byte-identical to the hash dtm3 recorded restoring the SAME file in
cover-containment SOW-04, confirming this stream started from the exact
state dtm3 left it in. After edit + restore: identical hash. `git diff`
and `git status --short` on the file: both empty. Re-ran the targeted
4-file suite (52/52) and the full `@sa/covers` package (44 files / 693
tests) after restoration — both green, TRUE EXIT 0.

## 4 — The gate

`make verify-full`, this repo's own mandated gate, run to completion,
TRUE EXIT captured directly to a file (never through a pipe): **0**.
First attempt read TRUE EXIT 2 — root-caused to a worktree-provisioning
gap in THIS stream's own setup (the fresh worktree was missing the
`.env` symlink RULING-261 requires from the main checkout; `make
doctor`'s `SA_MEDIA_ROOT` check failed as a result), unrelated to the
test itself. Fixed, re-ran to completion.

Full-log enumeration (the whole 3148-line log, not a marker grep): 37
`Test Files` summary blocks — 36 passed, 1 skipped (an empty-test
workspace). Zero occurrences of "N failed" with nonzero N anywhere.
Two lines matched a naive `Error:`/`failed` grep; read in context both
are stderr console output from a test deliberately exercising ITS OWN
degraded-failure code path (`narrate-code-process-event.test.ts`, which
itself passed 7/7) — not a real failure. Sum of every "N passed" count
across every workspace: **3940 tests passed**. The new file is
confirmed inside this exact run: `src/comicCover/
declaredSupportGeometryRegression.test.ts (3 tests) 37ms`.

## 5 — What is NOT graded here / open

- The PR review and merge decision belong to Master, not this stream.
- `CAPABILITIES.md` / `capabilities.generated.json` drifted by a few
  lines as a side effect of running `make verify-full`'s own capability-
  census regeneration step. Left uncommitted — out of this stream's
  scope (circle of control), noted for whoever owns that census next.
- Nothing perceptual was graded; this SOW is pure mechanical/behavioral
  proof.
