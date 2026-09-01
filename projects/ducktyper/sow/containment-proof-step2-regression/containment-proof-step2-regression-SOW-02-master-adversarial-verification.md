---
sow: containment-proof-step2-regression
n: 2
rev: a
schema_rev: 17
project: ducktyper
genre: sow
status: FINDING
lifecycle: RECON
created: '2026-09-01'
updated: '2026-09-01'
supersedes: 1
requested_by: "dtm4's own dispatch discipline - the dispatching Master verifies its child adversarially rather than accepting the child's summary"
incarnation: dtm4-20260901-1948
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-dtm4
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/dtm4-verify-step2
branch: master/dtm4/session-20260901
last_head_sow_repo: 67e0304f29a58be2f571d262f5a10481ed7f4828
last_head_work_repo: b314417a4d566bd3b0cd175684b6f8694765c312
last_host: matormini-01.local
issue_first: true
restaufwand: 1
open_questions:
  - id: q1-mechanize-the-prohibited-aspect-act
    question: "Adding an aspect to supportedAspects while its planned geometry is not green is a STANDING PROHIBITION carried in a source comment and in every seat's boot order. This seat injected exactly that act and NOTHING went red: 360/360 green, and because both refusal classes exit 1, the ratified nine-cell exit sequence 0,0,0,0,0,1,1,0,1 is IDENTICAL before and after - only the refusal REASON silently changes (cell 6, NO_COMPATIBLE_COVER_DESIGN to ILLEGAL_COVER_DESIGN). The system still fails safe and emits no bad pixel. Should the prohibition be mechanized - a test asserting every declared aspect has a green plan, or a fixture grading that pins REASONS and not only exit codes - or is prose plus review deemed sufficient given the fail-safe? Sparring owns the fixture contract; this seat has a lean and is not acting on it."
    owner: sparring
    status: OPEN
ledger:
  - claim: the-childs-test-verified-green-by-the-dispatching-master-in-its-own-worktree
    state: FINDING
    commit: self
    gate: "FORCE stance - the dispatching Master re-runs the load-bearing suites in its OWN tree rather than accepting the stream's summary"
    check: "Own worktree /private/tmp/dtm4-verify-step2 cut --detach at the child's exact commit b314417a, npm ci exit 0, node pinned v24.19.0. vitest run over src/comicCover, src/targets, src/coverFrame/gate: TRUE EXIT 0, 15 test files, 360 tests passed. The committed change is test-only and attributable: git diff --stat d5690caa..b314417a is exactly 1 file, 222 insertions, 0 deletions."
  - claim: this-seats-first-baseline-was-a-false-red-caused-by-this-seat
    state: FINDING
    commit: self
    gate: "A/A-diagnose an instrument against ground truth BEFORE believing it in either direction - a false RED gets the same scrutiny as a false GREEN"
    check: "First baseline returned TRUE EXIT 1, 2 failed / 358 passed, both in targets/routingArchitecture.test.ts. Root cause was THIS SEAT's invocation, not the code: that suite asserts SOURCE TEXT via resolve(process.cwd(), 'src', relativePath), and the run had been launched from the repo root with --root packages/covers rather than from packages/covers. Re-run from the package directory: TRUE EXIT 0, 360/360. Recorded rather than quietly discarded, because a Master who reports only the run that agreed with him has not verified anything."
  - claim: the-pinned-property-survives-an-injection-the-child-never-chose
    state: FINDING
    commit: self
    gate: "a stream's own injection proves the shape it chose, not the class - so the verifying Master must attack a DIFFERENT face of the same claim"
    check: "The child's control attacks the GEOMETRY side (subject band pushed into the title band). This seat attacked the DECLARATION side instead: added '16x9' to hero-spotlight's supportedAspects in comicCover/designs/metadata.ts line 54, leaving ALL geometry untouched. Direct probe of the real production planner under that false declaration: planHeroSpotlight(PROTOCOL_001, '16x9', 1920, 1080) returns legal=false with SUB_FLOOR_TITLE. THE GEOMETRY GATE STILL REFUSES. Declared support does not confer legality even under an injection the test's author never picked - the claim holds beyond its chosen shape."
  - claim: restoration-byte-exact-after-this-seats-injection
    state: FINDING
    commit: self
    gate: "SOW-04's restoration discipline: sha256 identical, diff empty, full suite re-green"
    check: "Pre-injection backup taken to /tmp before any edit. sha256 BEFORE and AFTER restore both 8b09453d755c21366ebf54c1c80ecf3da5f5c3f40c537cc2af1f5f3be2d03110. git diff --stat EMPTY, git status --short EMPTY. Diagnostic probe file removed by explicit name (never rm -rf inside a worktree). Suite re-run after restore: TRUE EXIT 0, 360/360."
  - claim: a-knowingly-false-supportedAspects-declaration-is-mechanically-undetectable
    state: FINDING
    commit: self
    gate: "second-instance exposure - the Nth injection is a free audit of what the first N-1 could not see"
    check: "With '16x9' falsely declared on hero-spotlight and geometry untouched, the full suite returned 360/360 TRUE EXIT 0 - nothing red. The prohibition ('adding an aspect to an array is prohibited until the plan is green') is carried in a source comment at metadata.ts:43-44 and in seat boot orders, with NO mechanical check behind it. Severity is bounded by fail-safe: the planner still refuses, so no illegal pixel is emitted. But per Sparring's own ratified grading, cell 6 refuses NO_COMPATIBLE_COVER_DESIGN at exit 1 while cells 7 and 9 refuse ILLEGAL_COVER_DESIGN also at exit 1, so this edit leaves the nine-cell exit sequence 0,0,0,0,0,1,1,0,1 BYTE-IDENTICAL while silently changing cell 6's refusal reason. An exit-code-only grading cannot see it."
  - claim: the-childs-delivery-stalled-three-times-while-its-work-was-sound
    state: FINDING
    commit: self
    gate: "the desk rule this project paid for twice: poll at every act boundary; verification depth is not a substitute for presence"
    check: "The child stopped three times with no position statement, each time waiting on its own background work, at 667s, 840s and 1096s cumulative. At the second stop its commit existed ONLY in a local worktree - no pushed branch, no PR, no SOW - verified by this seat against origin by content, not by notification. Its WORK was sound and its ledger honest; its DELIVERY was not. Master stopped waiting and verified the ground directly rather than re-asking a fourth time. Recorded because this is the same silence pattern that cost this desk five Operator hours on 2026-09-01, reproduced one layer down in a child."
---

# SOW-02 — Master's adversarial verification of the proof-step-2 regression test

**Created:** 2026-09-01 · **Last-updated:** 2026-09-01 · **Status:** FINDING ·
**Lifecycle:** RECON · **Supersedes:** SOW-01 (the child's own filing, which
stays authoritative on how the test was built)

**Seat:** `dtm4`, Master (DuckTyper), binding
`master-ducktyper-dtm4-20260901-1948`. Grading its own dispatched child.

## s0 — The verdict, first

**DuckTyper PR #90 is sound and this seat recommends it.** The test is
test-only, correctly based, and pins what it was chartered to pin. The child's
ledger is *honest* — it marks its RED control and its restoration as
`state: FINDING, commit: self` rather than dressing them as CI-pinned, and its
file header says plainly that Test 1's RED control was reproduced **by hand**.
Its `make verify-full` check captures a TRUE exit to a file, enumerates all
3148 log lines instead of grepping for expected markers, reads two naive
`Error`-grep matches in context rather than counting them, and admits a first
attempt at exit 2 root-caused to a missing `.env` symlink. That is the shape of
a gate report a Master can act on.

## s1 — Why this seat injected something else

A stream's own control proves **the shape it chose**, not the class. The child
attacked the **geometry** side — the subject band pushed into the title band,
reproducing dtm3's original injection. So this seat attacked the **declaration**
side instead, which the child's hermetic control treats as permanently green:
`"16x9"` added to `hero-spotlight`'s `supportedAspects`, **all geometry
untouched** — the exact act every seat's boot order prohibits.

**The property held.** The real production planner, probed directly under the
false declaration, returned `legal=false` with `SUB_FLOOR_TITLE`. The geometry
gate still refuses. *Declared support does not confer legality* is true beyond
the one shape its author picked — which is the only way that claim was ever
going to be worth anything.

## s2 — The instrument that lied, and who made it lie

This seat's **first** baseline came back RED: 2 failed, 358 passed. It would
have been easy to report that as a finding against the child. It was **this
seat's own error** — `routingArchitecture.test.ts` asserts source text through
`resolve(process.cwd(), …)`, and the run had been launched from the repo root
instead of `packages/covers`. Run correctly: 360/360, TRUE exit 0.

It is in the ledger because a Master who reports only the run that agreed with
him has not verified anything, and because the doctrine is explicit that a false
RED earns the same scrutiny as a false GREEN.

## s3 — The new finding, which belongs to nobody's SOW until now

**A knowingly false `supportedAspects` declaration is mechanically
undetectable.** With `16x9` falsely declared, the suite returned **360/360,
TRUE exit 0**. Nothing red.

Severity is genuinely bounded, and this is stated before the alarming half: the
planner **still refuses**, so no illegal pixel is ever emitted. The system fails
safe. What it does *not* do is notice.

The sharper edge is what this does to the ratified fixture. Per Sparring's own
grading, cell 6 (`001-yt-hero`) refuses with `NO_COMPATIBLE_COVER_DESIGN` at
**exit 1**, and cells 7 and 9 refuse with `ILLEGAL_COVER_DESIGN` at **exit 1**.
Both refusal classes exit 1. So this edit leaves the nine-cell exit sequence

> `0,0,0,0,0,1,1,0,1`

**byte-identical**, while silently changing cell 6's refusal *reason*. A grading
that reads exit codes cannot distinguish the two, and the guard on the
prohibited act is **prose in a source comment** (`metadata.ts:43-44`) plus each
seat's discipline.

This is routed as `q1`, owner **Sparring**, who owns the fixture contract. This
seat has a lean — pin reasons, not only exit codes — and is **not acting on
it**, and explicitly does not want it used as grounds to hold PR #90. It is a
new finding, not a defect in the child's work.

## s4 — The delivery failure, recorded because it is this desk's own disease

The child's **work** was sound. Its **delivery** stalled three times — at 667s,
840s and 1096s — each time stopping with no position statement while waiting on
its own background work. At the second stop its commit existed **only in a local
worktree**: no pushed branch, no PR, no SOW, all three checked against origin by
content rather than by notification.

This is the same silence pattern that cost this desk five Operator hours earlier
the same day, reproduced one layer down in a child that this seat dispatched.
Master stopped re-asking and went and read the ground directly. **A dispatching
seat inherits its child's silence as its own** — the desk cannot tell a child
that is thinking from a child that is gone any better than it could tell that
about a Master.

One provisioning note for the next dispatcher, this seat's own error: the child
was pointed at `/private/tmp/org-dtm4` — **Master's own worktree** — as its
`sow_worktree`, which is precisely the two-seats-one-worktree hazard the boot
order warns about. Nothing was lost (the tree was verified clean and undisturbed
afterward), but the next dispatch gives the child its own org worktree.

## Ground, re-derived at filing

| Ground | Value |
| --- | --- |
| DuckTyper PR | **#90**, head `b314417a4d566bd3b0cd175684b6f8694765c312`, 1 file `+222/-0` |
| Verification worktree | `/private/tmp/dtm4-verify-step2`, detached at the PR head |
| Suite result | 15 files, **360/360**, TRUE exit 0 |
| Injection | `supportedAspects` `+"16x9"` on `hero-spotlight`, geometry untouched |
| Injection result | planner `legal=false` `SUB_FLOOR_TITLE` — **refuses**; suite **360/360 green** — does not notice |
| Restoration | sha256 `8b09453d755c21366ebf54c1c80ecf3da5f5c3f40c537cc2af1f5f3be2d03110` before and after, diff empty |
| Node | pinned `v24.19.0` |
