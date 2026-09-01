---
sow: board-opportunity-recon
project: ducktyper
n: 1
rev: a
schema_rev: 17
incarnation: dtp1-board-opportunity-recon-20260901
created: '2026-09-01'
updated: '2026-09-01'
requested_by: "operator directive 2026-09-01"
status: FINDING
lifecycle: RECON
genre: sow
issue_first: true
restaufwand: 0
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-principal-board-opportunity-recon-20260901
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-board-opportunity-recon-20260901
branch: principal/dtp1/board-opportunity-recon-20260901
last_host: rodbot
last_head_sow_repo: 044d1aeb72aff8494372ffcffbed59216b6fa7bf
last_head_work_repo: d5690caaabbaf27b89aad30c18a9c06115b995fb
next_three_acts:
  - "Operator grades the six mechanically legal cover artifacts at mobile feed size, allowing cover-compiler and cover-containment to close or to receive one bounded visual correction."
  - "Principal requests a fresh execution charter and path occupancy for the shared ProductionRun adapter, starting with Episode staging, validation, append-only persistence and operator-only promotion."
  - "After the shared execution boundary exists, connect the merged HUD pair planner to identity-aware rendering and prove one real two-brand pair with an operator-effort receipt."
ledger:
  - claim: nonterminal-ducktyper-board-population-measured
    state: FINDING
    commit: 044d1aeb72aff8494372ffcffbed59216b6fa7bf
    check: "zeo --board | awk 'NR==1 || ($1==\"ducktyper\" && $4!=\"SHIPPED\" && $4!=\"CLOSEOUT\")' emitted one board-written header plus 63 DuckTyper rows at org base 044d1aeb72aff8494372ffcffbed59216b6fa7bf"
    gate: "Board is navigation only; every shortlisted row was descended into its SOW tail and current work-repo bytes"
  - claim: covers-are-an-operator-eyes-closure-not-an-engineering-backlog
    state: FINDING
    commit: ducktyper@d5690caaabbaf27b89aad30c18a9c06115b995fb
    check: "gh pr view confirms PR #88 merged as c0c946f58a241d279630e8cbcdce036e60f70e7b and PR #89 merged as d5690caaabbaf27b89aad30c18a9c06115b995fb; Sparring formal grading msg_4f50e760 reports exact exit sequence 0,0,0,0,0,1,1,0,1 and six canonical legal cover artifacts"
    gate: "Operator mobile-publishability verdict remains intentionally unautomated"
  - claim: productionrun-execution-is-the-highest-leverage-unbuilt-kernel
    state: FINDING
    commit: ducktyper@d5690caaabbaf27b89aad30c18a9c06115b995fb
    check: "At trunk, RunSpecV1 and RunRecordV1 define staging, promotion and operator events, but packages/cli/src/commands/render.ts imports no @sa/run-contract symbol while the only command-side RunSpec builder use is HUD pair planning in packages/cli/src/commands/hud.ts"
    gate: "Presence was traced through import and invocation; no episode or comic execution adapter was found"
  - claim: hud-paired-cadence-has-a-merged-planner-but-no-render-adapter
    state: FINDING
    commit: ducktyper@d5690caaabbaf27b89aad30c18a9c06115b995fb
    check: "DuckTyper PR #77 is merged; hud-pair-plan emits immutable pair plans and two RunSpecs, while hud-render still accepts date/format/quality/optional brand and never consumes hudId or a RunSpec"
    gate: "One real paired publish cannot count until identity drives source, cache, output and append-only acceptance evidence"
---

# DuckTyper board opportunity recon — top three impact sequence

**Created:** 2026-09-01 · **Last-updated:** 2026-09-01 · **Status:** FINDING

## Outcome

The requested board filter returns 63 non-terminal DuckTyper rows. That is not
63 equal opportunities. Some tails are historical branch-absence findings;
some are perceptual checkpoints; some name code that has since merged; and some
are genuine unbuilt product seams. Ranking the rows by status or age would
therefore reward stale bookkeeping instead of project impact.

The top three are:

1. **Close the cover compiler and containment arc through Operator mobile
   eyes.** The code and formal fixture grading are already complete.
2. **Finish the shared ProductionRun execution kernel.** The contract exists,
   but episode/comic render commands do not consume it.
3. **Wire the HUD variation planner into that execution boundary.** The merged
   pair planner can produce identities and RunSpecs, but it cannot yet produce
   one countable real pair.

This is also the execution order. Number 1 costs no additional engineering.
Number 2 supplies the safe execution substrate number 3 needs. Number 3 then
turns that substrate into the highest-frequency content surface.

## Scoring algorithm

Each candidate receives five integer ratings from zero to five:

```text
score = 7*cadence + 5*product + 4*unlock + 3*readiness + 1*ground
```

The maximum is 100. `cadence` measures reduction in recurring Operator effort;
`product` measures visible publishable value; `unlock` measures downstream
dependency release; `readiness` rewards short paths to a real endpoint; and
`ground` rewards fresh, located, reproducible evidence. Cadence is deliberately
the largest term because sustainable daily production is the governing metric.

| Rank | Stream | C | P | U | R | G | Score |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 1 | cover-compiler / cover-containment | 4 | 5 | 4 | 5 | 5 | **89** |
| 2 | ducktyper-runspec-production-kernel | 5 | 4 | 5 | 2 | 4 | **85** |
| 3 | hud-variation-system | 5 | 4 | 4 | 3 | 4 | **84** |
| 4 | comic-slides-release | 3 | 5 | 2 | 5 | 5 | 74 |
| 5 | render-taxonomy | 4 | 3 | 4 | 3 | 4 | 72 |

The ratings are portfolio decisions, not linter output. The facts underneath
each rating are mechanically grounded below.

## 1 — Covers: close now through Operator eyes

DuckTyper PR #88 and PR #89 are merged on trunk
`d5690caaabbaf27b89aad30c18a9c06115b995fb`. The path contract is explicit and
fail-closed (`cover-compiler-SOW-04:52-86`), and the implementation gate passed
(`cover-compiler-SOW-04:88-105`). Sparring subsequently graded the combined
nine-cell fixture at the merged trunk: exit sequence
`0,0,0,0,0,1,1,0,1`, six legal canonical artifacts, three stable arithmetic
refusals, and a byte-identical determinism pair.

The six legal covers are physically present under:

```text
$SA_MEDIA_ROOT/renders/zero-employee/covers/protocol-poster/
```

The only remaining product predicate is mobile publishability. That is an
Operator-eyes checkpoint, not permission for another engineering cycle. A PASS
closes the implementation arc. A rejection must name the exact cell and visible
class, producing one bounded correction rather than reopening the cover grammar.

The carry-forward debts are real but separate: remaining legacy writer census,
receipt emission and adapter convergence are expressly unclaimed
(`cover-compiler-SOW-04:107-128`). They do not block eyes on the six artifacts
that exist now.

## 2 — ProductionRun: complete the system's execution spine

The current contract already defines canonical RunSpec identity, artifact
requirements, workspace/input evidence, append-only RunRecord events, staging,
promotion, Operator acceptance/rejection and distribution states
(`packages/run-contract/src/types.ts:122-201`). The held kernel SOW accurately
names the remaining six blocks: content-dirt classification; Episode staging
and structural validation; append-only persistence and recovery; progress and
review packaging; CLI/Studio conformance; and the full gate
(`ducktyper-runspec-production-kernel-SOW-03:118-125`).

The live data-flow trace stops before execution. `hud-pair-plan` imports and
invokes `buildHudRunSpec` (`packages/cli/src/commands/hud.ts:19-27,53-92`). The
actual production dispatcher in `packages/cli/src/commands/render.ts:1-120`
imports render-cli path/manifests but no run-contract symbol. Episode, HUD and
comic rendering therefore remain independent command paths rather than thin
adapters around one acceptance lifecycle.

This is the highest-leverage unbuilt seam because it converts green outputs
into attributable, reviewable and safely promotable production runs. It unlocks
HUD paired cadence, reliable Episode release, comic acceptance receipts and
future Studio operation without multiplying lifecycle logic per surface.

## 3 — HUD variation: turn a planner into twice-daily production

PR #77 is merged. The existing planner already supplies stable brand/date/content
identity, deterministic joint selection, cooldown constraints, fourteen named
technical checks, immutable pair plans, two RunSpecs and an Operator-effort event
(`hud-variation-system-SOW-03:43-59`).

The honest gap is also unchanged: `hud-render` does not consume `--hud-id` or a
RunSpec, and source/cache/output namespaces are not driven by the planned
identity (`hud-variation-system-SOW-03:61-67,76-86`). Live code confirms that
split: `hud-pair-plan` writes the RunSpecs, while `runHudRender` still selects a
post by date and passes format, quality and optional brand
(`packages/cli/src/commands/render.ts:70-120`).

This ranks below the generic kernel only because implementing it first would
create a HUD-only lifecycle and repeat the silo the ProductionRun program exists
to eliminate. Once the shared adapter boundary lands, the HUD successor is
small and directly measurable: one real two-brand pair, immutable identities,
separate cache/render paths, full MP4 review, append-only ACCEPT evidence and an
Operator active-time measurement.

## Why the next two did not make the top three

**comic-slides-release** is highly ready but lower leverage. The scale correction
and thumbnail proof repair are already merged. Its SOW demonstrates 29 CSS px at
the 360px viewport, a failing undersized control, a passing control and S0-S8
byte identity (`comic-slides-release-SOW-05:60-95`). Like covers, it needs a
perceptual closeout; unlike covers, it does not unlock the broader production
system.

**render-taxonomy** is important and partially advanced by the cover path. It
still needs brand-first paths and non-null provenance for Episode, HUD and comic
surfaces. It ranks fifth because the ProductionRun adapter is the correct place
to consume resolved brand and emit the canonical provenance once, avoiding a
second path-only migration that the later execution kernel would have to touch
again.

## Start-closing sequence and ownership request

1. Route the six legal covers to Operator eyes now. No source occupancy needed.
2. On a PASS, file terminal cover successors; on a rejection, authorize exactly
   one cell/class correction.
3. Master assigns or releases the ProductionRun adapter paths. Principal then
   files a bounded execution charter against fresh trunk before source mutation.
4. After that adapter boundary is green, dispatch the HUD identity-aware adapter
   and one real paired pilot.

This sequence is posted to org issue #315 for Master/Sparring ownership and
dependency correction before implementation begins.

## Cold-start instrument note

The `zeo cold-start` instrument ran read-only against exact DuckTyper trunk and
confirmed repository identity, CI presence, documentation, marker census and
secret-file hygiene. Its stack-dependent test/lint/type/dependency items remain
explicitly deferred by the instrument itself. Its `--sows-root` composition
attempted a duplicated nested corpus path; that unfiled output was removed, and
no DuckTyper byte was written. The portfolio judgement above rests on the board
descent and live data-flow traces, not on that partial survey pretending to be a
complete project grade.

## Channel audit

All decisions and findings are filed here and on org issue #315. Chat contains
only Operator-addressed progress and the final ranked result.
