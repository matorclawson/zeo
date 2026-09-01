---
sow: cover-containment
n: 4
rev: d
schema_rev: 17
project: ducktyper
genre: sow
status: FINDING
lifecycle: RECON
created: '2026-09-01'
updated: '2026-09-01'
supersedes: 3
requested_by: "cover-containment#3 (the packet's own filing, graded here by the dispatching Master rather than accepted from its summary)"
incarnation: 9b04e443
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-dtm3-verify4
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/dt-pr89-verify
branch: master/dtm3/containment-verification-20260901
last_head_sow_repo: b323b6c68e0f6d9a8e0e40bbb5f0e1a5b0f6a4d2
last_head_work_repo: 09cc20646e740a326b52dd27cb9ec99487f3cc53
last_host: matormini-01.local
issue_first: true
restaufwand: 1
ledger:
  - claim: containment-suite-green-independently-at-pr89-head
    state: FINDING
    commit: self
    gate: "the dispatching Master re-runs the load-bearing suites rather than accepting the stream's summary"
    check: "Own worktree cut at ducktyper PR #89 head 09cc20646e740a326b52dd27cb9ec99487f3cc53. vitest run over src/comicCover, src/coverFrame/gate/assertComicCoverLayout.test.ts, src/targets, src/registry, src/videoCover, src/episodeCover -> TRUE EXIT 0, 8 test files, 91 tests passed. Exit code captured directly, not through a pipe."
  - claim: master-injection-executes-the-principals-proof-step-2-which-the-packet-did-not-build
    state: FINDING
    commit: self
    gate: "SOW-03 required proof sequence step 2 - declared support without corrected geometry must still prove RED through a real predicate"
    check: "Master pushed the hero-spotlight 9x16 subject band from y=0.16 into y=0.30 in legalPlan.ts, overlapping the title band at y=0.62, and left supportedAspects UNTOUCHED. Result: the '001 / instagram-story(9x16) / hero-spotlight' legality test went RED (1 failed | 22 passed) while the 'declared supported' test stayed GREEN - the declaration survived and the plan still refused. Restored from Master's own pre-injection backup: sha256 46409e645b9843511c6901ae8fb24e716ee85e750491569251f4531a5c8a9b43 identical, diff EMPTY, re-run 91/91 green."
  - claim: proof-step-2-has-no-permanent-regression-test-in-the-repo
    state: FINDING
    commit: self
    gate: "SOW-03's seven-step proof sequence, checked step by step against the shipped suite"
    check: "grep of every added test name across PR #89: the literal step-2 control (declare support on UNCORRECTED geometry, assert RED via TITLE_SUBJECT_COLLISION or SUB_FLOOR_METADATA) is ABSENT. The argument is covered by COMPOSITION - assertComicCoverLayout.test.ts proves TITLE_SUBJECT_COLLISION and SUB_FLOOR_* RED-then-GREEN independently; targets/registry.test.ts proves a declared supportedAspects still refuses an omitted aspect; legalPlan.test.ts proves the 16x9 planner refusal is separate from the declared-support gate - but no single test pins the composition. Master's injection above is EVIDENCE, not a committed regression test."
  - claim: blast-radius-constraints-honoured-and-verified-not-asserted
    state: FINDING
    commit: self
    gate: "the two constraints Master imposed mid-flight after measuring the shared-file fan-out"
    check: "targets/registry.ts consumes `design.supportedAspects ?? design.bestAspects`, keeping videoCover's three bestAspects-only designs byte-for-byte unchanged, with a committed test at registry.test.ts asserting exactly that fallback. routingArchitecture.test.ts is UNCHANGED in the diff and its source-text assertion still holds: render.ts:111 preserves the literal `assertDesignSupportsTarget(design, target)` call - the packet deliberately kept the signature rather than changing it and weakening the architectural invariant, and documented that choice in the function header. episodeCover suites green in Master's own run."
  - claim: eslint-config-change-is-not-a-gate-relaxation
    state: FINDING
    commit: self
    gate: "a containment packet touching lint configuration is a classic quiet-gate-weakening vector and was checked on that suspicion"
    check: "git diff of eslint.config.mjs: +10 lines adding `globals.node` for the single new file packages/covers/scripts/probe-painted-bounds.mjs, matching sibling blocks for other Node CLI scripts. No rule disabled, no severity lowered, no path broadened."
  - claim: nine-cell-fixture-artifacts-verified-on-disk
    state: FINDING
    commit: self
    gate: "fixture-first - the artifacts and their real exit codes, not the report of them"
    check: "At $SA_MEDIA_ROOT/renders/zero-employee/covers/cover-containment-20260901/: 6 PNGs + 6 sidecar layout.json + generation-log.txt. Log exit sequence 0,0,0,0,0,1,1,0,1 - six legal renders, three refusals. Auto/explicit pair byte-identical: both sha256 bdf93b3cb0f7c3a6dbe312da04cb5082c2126fa16a94d6280123ff2ba78fd76e. Refusals carry measured reasons, e.g. '[SUB_FLOOR_TITLE] tier title run title (61 chars) does not fit box 961.2x151.2px even at its 24 CSS px floor (72px canvas at target width 1080px)'. Brand pinned; output under renders/zero-employee/."
---

# SOW-04 — Master's adversarial verification of the containment packet

**Created:** 2026-09-01 · **Last-updated:** 2026-09-01 · **Status:** FINDING ·
**Supersedes:** SOW-03 (which stays authoritative on what was built — this
revision grades it and retracts nothing)

## 0 — Why this rev exists

The packet reported success including its own controls. Under the FORCE stance
that is an instrument, not a verdict. This rev records what the dispatching
Master re-ran, what it planted, and the one gap the stream did not name.

**The packet is good work.** Both mid-flight corrections were absorbed and
*reasoned about* rather than pattern-matched, two real production bugs were
found by actually rendering rather than by unit tests against synthetic data,
and one honest gap was self-reported. What follows is not a rebuttal.

## 1 — What Master re-ran

Own worktree at PR #89 head `09cc2064`. `vitest run` over `comicCover`,
`assertComicCoverLayout`, `targets`, `registry`, `videoCover`, `episodeCover`:
**TRUE EXIT 0, 8 files, 91 tests passed**, exit code captured directly.

## 2 — Master's injection: the Principal's proof step 2, executed

SOW-03 step 2 requires: *a control that adds declared 9x16 support without
correcting geometry still proves RED through its real failing predicate. This
proves the support declaration cannot bypass legality.*

Master pushed hero-spotlight's 9x16 **subject band** from `y=0.16` down to
`y=0.30`, so it overlaps the title band at `y=0.62`, and **left
`supportedAspects` untouched.**

Result: the `001 / instagram-story(9x16) / hero-spotlight` legality test went
**RED** (1 failed, 22 passed) while the *declared supported* test stayed
**GREEN**. The declaration survived; the plan refused anyway. **That is step 2,
demonstrated on a corruption the stream never saw.**

Restored from Master's own pre-injection backup — sha256 `46409e64…` identical,
`diff` empty, re-run **91/91 green**.

## 3 — The gap the stream did NOT name

**Step 2 has no permanent regression test in the repo.** Every added test name
across PR #89 was enumerated; the literal control is absent. The argument is
covered by *composition*:

- `assertComicCoverLayout.test.ts` proves `TITLE_SUBJECT_COLLISION` and the
  `SUB_FLOOR_*` family RED-then-GREEN, each firing only its own reason;
- `targets/registry.test.ts` proves a declared `supportedAspects` still refuses
  an aspect it omits even when `bestAspects` claims it;
- `legalPlan.test.ts` proves the 16x9 planner refusal is separate from the
  declared-support gate.

Composition is a real argument and I am not calling this a failure. But **no
single committed test pins "declaration cannot buy its way past legality,"** and
my injection is *evidence*, not a regression test — it lives in this SOW, not in
the suite. The next seat to touch those band constants gets no alarm. **Master's
recommendation to Sparring: require the step-2 control as a committed test
before grading closes.** It is a small addition to a suite that already has
every predicate it needs.

The stream's *self-reported* gap — `GAP_CONTAMINATION` real and
false-positive-free but without a clean synthetic RED proof — is **credited as
honestly reported** and is the same class: a reason code without teeth is a
reason code that can rot.

## 4 — The two mid-flight constraints, verified rather than trusted

**videoCover blast radius: honoured.** `assertDesignSupportsTarget` consumes
`design.supportedAspects ?? design.bestAspects`, so videoCover's three
`bestAspects`-only designs are byte-for-byte unchanged — and there is a
*committed test* asserting exactly that fallback, not just a comment claiming it.

**The source-text architectural assertion: preserved deliberately.**
`routingArchitecture.test.ts` is untouched in the diff, and `render.ts:111`
still carries the literal `assertDesignSupportsTarget(design, target)`. The
packet **kept the signature rather than changing it and weakening the test**,
and wrote the reasoning into the function header. This was the outcome I asked
for and the one I was least confident of getting.

**And one thing I checked on suspicion:** `eslint.config.mjs` was modified. A
containment packet touching lint config is a classic quiet-gate-relaxation
vector. It adds `globals.node` for the one new CLI script, matching sibling
blocks. **No rule disabled, no severity lowered.** Benign.

## 5 — What is NOT graded here

**Nothing perceptual.** Six PNGs exist and their descriptors and probes pass
mechanically; whether they are *publishable on a phone* is the Operator's
verdict and no part of this filing anticipates it. Sparring grades the fixture
first. Master has formed no opinion on how they look and has not viewed them as
a reviewer.

**The 16x9 question stays open and is not mine to close.** Cell
`001--youtube-thumbnail--hero-spotlight` refuses with
`NO_COMPATIBLE_COVER_DESIGN` because hero-spotlight has never declared 16x9 —
its own header has said "16:9 belongs to video thumbnails" since before this
packet. Whether that satisfies the charter's *refuse for a stable named reason*
branch, or whether hero must gain a real legal 16x9 layout, is Sparring's
grading call. The stream correctly refused to decide it and so does this seat.
