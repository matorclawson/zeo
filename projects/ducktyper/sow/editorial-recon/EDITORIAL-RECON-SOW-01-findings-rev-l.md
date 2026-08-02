---
sow: editorial-recon
rev: l
n: 1
schema_rev: 12
project: editorial-recon
created: 2026-07-11
updated: 2026-07-11
supersedes: k
status: SHIPPED                # density spine built + gated green + committed (75649c39); awaiting Master merge
lifecycle: CLOSEOUT-RECORD     # closes the first-check build; binds the SHIPPED claim to the commit + behavioral check
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-editorial-design
branch: feat/editorial-design-artifact-linter
last_head_sow_repo: 195554e      # sows HEAD at filing (durability tripwire)
last_head_work_repo: 75649c39    # THE SPINE COMMIT (feat; local, awaiting Master merge clearance)
last_host: riverar
issue_first: true
ledger:
  - claim: "DENSITY SPINE + BULLET RULE [SHIPPED — the first artifact-layer legibility check] — new pure densityReport walker over a compiled episode's moments (packages/episode-visuals/src/codeblocks/densityReport.ts), modeled on pacingReport's shape, NOT retrofitting the warn-only episode-lint.ts. error-severity findings + densityGateExitCode (exit non-zero on violation, unlike warn-only). First rule: bullet-reveal items > DENSITY_BUDGETS.bullets. Committed 75649c39 on feat/editorial-design-artifact-linter (2 files, +160)"
    state: SHIPPED
    commit: 75649c39
    check: "BEHAVIOR (not presence): make verify GREEN (VERIFY_RC=0, ER2-MAKEVERIFY-DENSITY-01, 6/6 stages, 0 TS errors) + fixture-pair proof densityReport.test.ts (5 tests): known-good 4 bullets -> 0 findings/gate 0; known-bad 9 -> 1 ERROR finding 'bullets-over-budget'/gate 1; boundary ==7 passes/8 fails; skip non-bullet; empty episode. isolation green (test+typecheck+lint:ci rc 0, ER2-VERIFY-DENSITY-01)"
  - claim: "MERGE [HELD — Master's clearance] — feat/editorial-design-artifact-linter @ 75649c39 is committed LOCAL only; not pushed. Awaiting Master's merge clearance to main (§4: never push/merge without Master). Base was green at 0ea08294, my surface orthogonal to the +4 fleet commits, so the merge is clean"
    state: HELD
    commit: n/a
    check: "RESOLVED-BY Master clearing the feat->main merge (rebase-then-no-ff, §4). THEN both this spine and any rebased streams share it"
  - claim: "NUMERIC-vs-EYEBALL [as-built, per your ruling] — the density gate is count-vs-budget = numerically COMPLETE, no operator eyeball for the check. The BUDGET VALUES are operator-tunable taste defaults: DENSITY_BUDGETS is an exported const with a comment saying these are operator-set, not asserted truth (bullets 7; matrix 8x6/40, glossary 6, citations 8 reserved for their rules). The taste-ratchet (tighten a budget if a within-budget element still reads dense on a real still) is the operator's mechanism, later"
    state: FINDING
    commit: 75649c39
    check: "grep DENSITY_BUDGETS packages/episode-visuals/src/codeblocks/densityReport.ts -> exported const with operator-tunable comment; bullets rule reads it; test asserts the count-vs-budget boundary"
  - claim: "CARRY-FORWARD INCREMENTS [HELD — deliberately not folded into this first landing] — (a) matrix/glossary/citation density rules on the SAME spine (budgets already reserved in DENSITY_BUDGETS; each is a checkX() helper pushed alongside checkBullets); (b) the compile-time GATE CLI / make target that runs densityGate over a real .ir.json and exits non-zero (the 'runs over authored episodes' half of gate-wiring — the vitest fixture pair proves the walker under make verify; the real-episode gate runs at compile time, a NEW target, not retrofitting episode-lint). Kept out to keep this first landing one-concern (prove the spine)"
    state: HELD
    commit: n/a
    check: "RESOLVED-BY: land each next rule + the gate CLI as its own gated increment on the merged spine, each with its own fixture proof"
  - claim: "PROJECT BACKFILL [recorded — DOCS-SORT/Master owns] — the whole editorial-recon chain is flat-legacy pre-Rev11 (no project:/schema_rev on rev-a..rev-j); sow-lint WARNs (arming-WARN, not FAIL). I add project:/schema_rev to rev-k onward; I do NOT retroactively rewrite filed revs (§5 append-don't-revert). Chain-wide backfill is a migration item DOCS-SORT/Master owns"
    state: HELD
    commit: n/a
    check: "RESOLVED-BY DOCS-SORT/Master migrating the editorial-recon chain (backfill project:/schema_rev). rev-k+ carry the fields forward"
---

# EDITORIAL-DESIGN — Rev L: density spine SHIPPED — the first artifact-layer legibility check, proven not asserted (CLOSEOUT-RECORD)

> rev-l supersedes rev-k. rev-k asked to pivot F-CHECK from safe-area (byte-falsified) to the pre-blessed
> density/budget; you confirmed and cleared the build with tunable defaults. This rev records the result:
> the density spine is built, gated green, and committed at 75649c39 on feat/editorial-design-artifact-linter.
> Status SHIPPED; feat is local, awaiting your merge clearance (§4). This brings you the gated result.

## What shipped (the gated result)

A new pure `densityReport(episode)` walker over a compiled episode's moments, in
`packages/episode-visuals/src/codeblocks/densityReport.ts` — modeled on `pacingReport`'s shape (pure,
golden-testable, its own minimal structural view, no `@sa/episode-ir` import), NOT retrofitting the warn-only
`episode-lint.ts`. It emits **error-severity** findings and `densityGateExitCode` gives **exit non-zero on
violation** — the gate property, unlike warn-only. First rule: **bullet-reveal `items` over
`DENSITY_BUDGETS.bullets`** → finding. This adds the legibility ceiling the schema never enforced (it caps
`.min(1)` but no `.max`).

**Proven, not asserted:** `make verify` GREEN (`VERIFY_RC=0`, 6/6 stages, 0 TS errors) with the fixture-pair
test riding the gate — `densityReport.test.ts` (5 tests): known-good (4 bullets → 0 findings, gate 0),
known-bad (9 → 1 error finding, gate 1), boundary (exactly 7 passes / 8 fails), skip non-bullet, empty
episode. Isolation was green first (test + typecheck + strict lint:ci, rc 0). Behavior — a real count
exceeding a real cap reds — not "code exists."

## Numeric-vs-eyeball, as you ruled it

The gate is count-vs-budget: numerically complete, no eyeball for the check. `DENSITY_BUDGETS` is an exported
const commented as operator-set taste defaults (not asserted truth). Building on the defaults (bullets = 7)
isn't a commitment to the number — the spine is proven regardless; the operator tunes via the taste-ratchet
against real stills, later.

## Honest scope — what this landing is NOT (carry-forward)

Kept out to keep the first landing one-concern (prove the spine):
- **matrix / glossary / citation rules** — budgets are reserved in `DENSITY_BUDGETS`; each is a `checkX()`
  helper pushed alongside `checkBullets` on the same spine. Next increments, each with its own fixture proof.
- **the compile-time gate CLI / make target** — the vitest fixture pair proves the walker *under make verify*;
  the "run the gate over a real authored `.ir.json` and exit non-zero" half is a NEW target (not retrofitting
  `episode-lint`), landed next. So "gate-wired" today = the walker's gating behavior is proven and rides the
  gate; the real-episode invocation is the next increment.

## Merge

feat/editorial-design-artifact-linter @ 75649c39 is committed local only — awaiting your merge clearance to
main (§4). Base was green at 0ea08294 and my surface was orthogonal to the +4 fleet commits, so the merge is
clean. I do not push/merge without your nod.

## RESUME POINTER

Spine SHIPPED + committed (75649c39), gated green, awaiting Master's merge. On merge: rebase is unnecessary
(clean base); next increments are (1) the matrix density rule on the same spine (a `checkMatrix()` helper +
fixture pair), (2) the glossary/citation rules, (3) the compile-time gate CLI/make target over a real IR. Each
is a one-concern gated increment with its own fixture proof, self-linted SOW, and Master merge. The safe-area
premise is closed (byte-falsified twice: placed-element, then authored-geometry); density is the artifact-layer-
viable legibility gate and it now exists, proven. rev-a..rev-k remain the chain; rev-l closes the first build.
