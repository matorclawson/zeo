---
sow: dep-lint
project: ducktyper
rev: a
n: "01"
schema_rev: 16
created: 2026-07-23
updated: 2026-07-23
supersedes:
status: HELD
lifecycle: DESIGN-MEMO
held_on: "the operator's spawn word. Chartered at RULING-053 s3 and refreshed here into bytes; nothing is built and nothing waits on a stream."
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: TBD-provision-fresh-off-origin-main
branch: TBD-feat/dep-lint
last_host: ENG-UK-0006
last_head_sow_repo: f8dae11
last_head_work_repo: bcfbbe5a
issue_first: true
ledger:
  - claim: charter-refreshed-into-bytes-so-the-spawn-never-depends-on-a-transcript
    state: FINDING
    commit: f8dae11
    check: "RULING-053 s3 chartered DEP-LINT with its DoD and boundary; this file restates it as a filable artifact with the boot message embedded (section E) per the operator's 2026-07-23 directive to keep the standing work in bytes. Falsifiable: read ducktyper/ruling/RULING-053-engine-split-phase-0.md s3 and compare."
---
# CHARTER - DEP-LINT - fence the one rule before the leak grows further

> **Status:** HELD on the spawn word · **Ground:** ducktyper/RULING-053 s3 · **Priority:** FIRST of
> the three standing engine charters, and the only one with urgency behind it.

## A. THE GOAL
RULING-053 s2 rules: **engine packages import no brand; brands import the engine.** Today that is
PROSE. This stream makes it MECHANICAL - a CI gate that fails any engine-group import of a
brand-group, wired into `make verify`. The whole Directive-4 argument is that after the repo split
a little Claude CANNOT inject brand into the engine because there is nothing to inject into; this
buys that enforcement early, inside the monorepo, where it stops the daily deepening.

## B. WHY FIRST
arch-sep measured 53 leak sites (rev-v) and recorded them as GROWING as mid-flight streams add
code. Every day unfenced, Phase-1's burndown target moves. The lint does not fix the 53; it makes
the 54th unmergeable. Small, independent, and it protects every other stream's work including the
other two charters, which will both be writing new engine code.

## C. THE DoD
1. The gate red-tests on a KNOWN leak and green-tests on a clean package (both demonstrated, not
   asserted).
2. Wired into `make verify` so it runs everywhere the gate runs.
3. A **MEASURED** baseline filed in the stream's SOW - the leak-site count at lint-landing, with
   its reproduction command. **Never the estimated 53**: measure, do not inherit a number.
4. `make verify-full` green twice at full depth.

## D. THE TWO DESIGN CRUXES (get these wrong and the lint is useless)
1. **THE RATCHET.** It must fence NEW leaks without blocking work on the existing ones, or the
   repo reds on day one and the gate gets disabled - which is worse than no gate. Baseline-and-
   ratchet, allow-list with the count, or path-scoped: the stream designs it and states the
   choice.
2. **SEAM-2 CHANGED WHAT LEGITIMATE ACCESS MEANS.** The comic packages now read brand through an
   ADAPTER-FED SHIM (landed at ducktyper 12545701; see `packages/comic-primitives/src/brand/
   active.ts` and the `descriptor.ts` siblings). A direct `@sa/brand` import is the violation; the
   shim path is CORRECT and must not be flagged, or the lint reds the very pattern the org just
   spent a stream landing. Read those files before writing a single rule.

## E. THE BOOT MESSAGE (paste after CLAUDE.md Rev 16 and roles/BOOT-LITTLE-CLAUDE.md)
> **You are DEP-LINT Claude.** One deliverable: a CI gate that fails when an engine package
> imports a brand package, plus the measured baseline it fences. You are a RELAY. sows repo
> `/Users/riverar/repos/profrodai/sovereignagents/org`, your dir `ducktyper/sow/dep-lint/`. No
> worktree exists - provision one off current `origin/main` in Boot Block 1.
> **First acts:** (1) Boot Block 1, then the handshake - stream `dep-lint`, SOW
> `DEP-LINT-SOW-01` (this charter), DoD in one sentence. (2) Read to EOF: this charter, then
> `ducktyper/ruling/RULING-053-engine-split-phase-0.md` (your ground, s2 the rule and s3 your
> charter), then `RULING-062` s3 (the three-entity separation your rule serves). (3) **Read the
> seam-2 shim bytes before designing** - `packages/comic-primitives/src/brand/active.ts` and
> `descriptor.ts` - so your rule permits the adapter path and flags only direct imports. (4)
> Recon: enumerate today's leak sites yourself and MEASURE the baseline; the 53 in the record is
> arch-sep's older count and is not yours to inherit. (5) Then design the ratchet (charter s D.1),
> file it as a SOW rev, and build only after that rev lands.
> **Boundaries:** you fence, you do not fix - burning down existing leaks is Phase-1 work owned by
> the streams that own those files. Commit by explicit pathspec, `git add` first for new files
> (RULING-072 s1). A sow-lint green is CANNOT-GRADE not PASS (RULING-073 s3) - your keystone is
> satisfied by writing real checks. `.episode-cache/` is tracked now (RULING-082).

## F. Resume pointer
Nothing built. On spawn: section E. Cites RULING-053 (charter + the one rule), RULING-062 s3,
RULING-072/073/082 (current filing discipline).
- Chartered by the DUCKTYPER Master, 2026-07-23
