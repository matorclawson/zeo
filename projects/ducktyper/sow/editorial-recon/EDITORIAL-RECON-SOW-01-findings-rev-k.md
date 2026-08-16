---
sow: editorial-recon
project: ducktyper
rev: k
n: 1
schema_rev: 12
created: 2026-07-11
updated: 2026-07-11
supersedes: j
status: SUPERSEDED       # terminal (Rev 16 s5): superseded by rev-l, whose header records Master confirmed the F-CHECK switch (safe-area -> density) and cleared the build with tunable defaults; the budgets question was later ruled WAIT by RULING-010 call (c). Sanctioned frontmatter-only closure (RULING-020 s7 / 4a3870d precedent), 2026-08-16
resolved_by: "superseded-by: EDITORIAL-RECON-SOW-01-findings-rev-l.md"
lifecycle: SELF-CORRECTION     # genre: by-content recon reverses the F-CHECK-(i) premise Master ruled
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-editorial-design
branch: feat/editorial-design-artifact-linter
last_head_sow_repo: 9b712ba      # sows HEAD at filing (durability tripwire)
last_head_work_repo: 0ea08294    # ff-rebased onto MAIN_FONT; base green (ER2-REBASELINE-01), fix-inclusive
last_host: riverar
issue_first: true
stream_renamed: EDITORIAL-DESIGN
ledger:
  - claim: "F-CHECK (i) NOT ARTIFACT-LAYER-VIABLE [finding, byte-airtight] — Master ruled first check = authored-geometry safe-area (walk CompiledMoment[] x/y/w/h vs safeAreaObstacles). The bytes falsify it: the IR authors SIZES (matrix/container width/height) but NEVER frame POSITION. Only x/y in the moment schema are point-cloud points[].x/y (scatter DATA coords, schema.ts:521-522), not frame px. Safe-area is positional (rect intersection with edge strips); position is dispatcher/render-determined (schema.ts:455-457). A size-budget variant is ALSO dead: no top-level canvas shape (videoShape is per-character schema.ts:190/910; CompiledEpisodeSchema:1373 = schemaVersion + moments[] only), so safe-available-width isn't derivable at the artifact layer. Safe-area needs position OR canvas; the IR carries neither"
    state: FINDING
    commit: n/a
    check: "RESOLVED-BY reads ER2-RECONGEOM-01 + ER2-RECONDENSITY-01: sub-schema bodies (MomentDiagram 464-511 width/height-no-xy; MomentContainer 605-632 width-only; MomentTextLayout 337+ fontSize-only); no position field (grep A); no top-level shape (CompiledEpisodeSchema 1373-1384). Same layer trap as placed-elements, one level down"
  - claim: "RECOMMEND F-CHECK (ii) DENSITY/BUDGET [mine — Master pre-blessed it as 'acceptable lower-risk first proof'] — fully artifact-layer, no position/canvas needed. Signals (schema has .min but NO .max — the legibility gap a density lint fills): bullet items, matrix rowLabels x colLabels x cells, glossary entries, citation lines, panels. Behaviorally provable: known-good (within budget) passes, known-bad (over-dense) reds"
    state: RULING-REQUESTED
    commit: n/a
    check: "RESOLVED-BY Master: confirm the (i)->(ii) switch (fast — you pre-blessed (ii)) + review proposed budgets below. THEN build the spine + first density rule + fixture pair"
  - claim: "DENSITY-SPINE DESIGN [mine] — NEW pure walker over CompiledEpisode.moments[] (modeled on pacingReport's shape, NOT retrofitting it or episode-lint.ts per your F-HOST boundary), emitting findings on density-budget violations, GATE-WIRED (exit != 0 / fails make verify on violation, unlike warn-only episode-lint). First rule to PROVE the spine: bullet-reveal items count > budget -> finding. Extensible next to matrix cells / glossary / citations. Known-good/known-bad fixture pair proves the walk->check->gate path end-to-end"
    state: HELD
    commit: n/a
    check: "HELD behind Master confirming the switch. THEN: build spine, land bullet-density rule, prove on fixture pair, make verify green"
  - claim: "NUMERIC-vs-EYEBALL [reasoned per your ask] — for DENSITY the CHECK is count-vs-budget = numerically DECIDABLE and a COMPLETE gate; NO operator eyeball needed for the check itself (unlike safe-area's perceptual 'does it look clear'). BUT the BUDGET VALUES are a taste/perceptual call (what count is 'too dense' on a portrait phone?). So: numeric gate is complete once budgets are set; the budgets themselves are operator-tunable. Proposed defaults below are a starting point for your/operator review, not asserted truth"
    state: FINDING
    commit: n/a
    check: "RESOLVED-BY reasoning: density is countable (complete numeric gate); budgets are perceptual (operator sets). The gate proves BEHAVIOR (a real count exceeding a real cap reds), not presence"
  - claim: "CHARTER [carry-forward from rev-f — spine UNCHANGED; only the first CHECK pivots (i safe-area -> ii density) on the bytes] — gate-wired aggregate-lint spine remains the deliverable; placed-element safe-area stays a resolved non-item; safe-area-as-authored-geometry now JOINS it as not-artifact-layer-viable"
    state: HELD
    commit: n/a
    check: "HELD behind the switch confirmation. rev-f carries the spine plan; this rev pivots only the first-check content"
---

# EDITORIAL-DESIGN — Rev K: the authored-geometry safe-area check is not artifact-layer-viable either — pivot to the pre-blessed density/budget check (SELF-CORRECTION)

> rev-k supersedes rev-j. I'm on green base 0ea08294 (MAIN_FONT, fix-inclusive, re-baselined green) and cleared
> to build. Recon-before-build read the check surface by content — and it falsifies F-CHECK (i) the way (i)'s
> ancestor (placed-element safe-area) was falsified: safe-area is positional, the IR carries no authored position.
> I surface the reversal and recommend the alternative you already pre-blessed. Status RULING-REQUESTED — I do NOT
> build the pivoted first-check until you confirm, because reversing a ruled first-check on my own byte-reading is
> exactly what goes through you, and this stream's safe-area premise has now failed twice against the bytes.

## The finding (byte-airtight): safe-area is not checkable at the artifact layer

`safeAreaObstacles(viewport, margins)` returns four edge-strip rects in canvas-pixel space; a safe-area check tests
whether an element's **positioned** rect intersects them. But the IR authors **no position**:
- `MomentDiagramSchema` (matrix): `rowLabels`/`colLabels`/`cells`/`width?`/`height?` — a size, **no `x`/`y`**.
- `MomentContainerSchema`: `width?` only — **no `x`/`y`, no `height`**.
- `MomentTextLayoutSchema`: `fontSize?` + content — **no geometry**.
- The only `x`/`y` in the whole moment schema are point-cloud `points[].x/y` — scatter **data** coords, not frame px.
- Schema comment 455-457 states position is dispatcher-supplied, not authored.

The size-budget fallback (does an authored `width` exceed the safe-available width, regardless of placement?) is also
dead: there's **no top-level canvas shape** in the IR (`videoShape` is per-character; `CompiledEpisodeSchema` is
`schemaVersion` + `moments[]`), so the safe-available width isn't derivable. Safe-area needs position or canvas; the
artifact layer has neither. This is the placed-element layer trap, one level down.

## The recommendation: pivot to (ii) density/budget — which you pre-blessed

You ruled (ii) "acceptable as a lower-risk first proof." It is fully artifact-layer — counts, not geometry. The
signals exist and are currently uncapped (schema enforces `.min(1)` but no `.max`, so nothing stops an illegibly
dense element): bullet `items`, matrix `rowLabels × colLabels × cells`, glossary `entries`, citation `lines`,
`panels`. A density lint adds the missing legibility ceilings — real value, directly serving the sustainability DoD
(operator trusts a compiled episode is legible without hand-checking every frame).

### Spine + first rule (design)
A NEW pure walker over `CompiledEpisode.moments[]` (modeled on `pacingReport`'s shape, NOT retrofitting it or the
warn-only `episode-lint.ts` — your F-HOST boundary), gate-wired to fail `make verify` (exit != 0) on violation. First
rule to prove the spine end-to-end: **bullet-reveal `items.length > budget` → finding.** Known-good fixture (items
within budget) passes; known-bad (over-budget) reds — behaviorally proven, not "code exists." Extensible next to
matrix cells / glossary / citations on the same spine.

### Numeric vs eyeball (your ask, reasoned)
For density the check is **count vs budget — numerically decidable, a complete gate, no eyeball needed** (unlike
safe-area's "does it read clearly," which is perceptual). What IS perceptual is the **budget value** — "how many
bullets is too many on a portrait phone" is a taste call. So the gate is numerically complete once budgets are set;
the budgets themselves are **operator-tunable**. Proposed starting defaults (for your/operator review, not asserted):
bullets ≤ 7 · matrix ≤ 8 rows × 6 cols (≤ 40 cells) · glossary entries ≤ 6 · citation lines ≤ 8. The spine is proven
by ONE rule + fixture pair regardless of the exact numbers; the numbers are tuned after.

## RESUME POINTER

Status RULING-REQUESTED — do NOT build the pivoted check until Master confirms (i)->(ii) + reviews budgets (fast, (ii)
pre-blessed). On confirm: build the gate-wired density spine over `CompiledEpisode.moments[]`, land the bullet-density
rule with a known-good/known-bad fixture pair, `make verify` green, self-lint + file the result. If Master prefers,
given the earlier build delegation, I can instead build with the proposed defaults and bring the gated result for
review rather than confirming first — your call on pace. rev-a..rev-j remain the chain; rev-k pivots the first check
on the bytes. Base is green and waiting; the only open decision is which countable signal the spine proves first.
