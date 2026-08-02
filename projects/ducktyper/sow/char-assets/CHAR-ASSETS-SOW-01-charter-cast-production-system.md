---
sow: char-assets
project: ducktyper
rev: a
n: 1
schema_rev: 16
created: 2026-07-23
updated: 2026-07-23
supersedes: "0"
status: HELD
lifecycle: DESIGN-MEMO
held_on: "the operator's spawn word. Chartered at RULING-022 (the three-spike ladder) and refreshed here into bytes with the Directive-4 boundary and the boot message; nothing built."
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: TBD-provision-fresh-off-origin-main
branch: TBD-feat/char-assets
last_host: ENG-UK-0006
last_head_sow_repo: f8dae11
last_head_work_repo: bcfbbe5a
issue_first: true
ledger:
  - claim: charter-refreshed-with-the-directive-4-boundary-that-post-dates-it
    state: FINDING
    commit: f8dae11
    check: "RULING-022 chartered char-assets before Directive 4 existed. RULING-053 s2 later assigned this stream a boundary line (MECHANISM into engine, INSTANCE into tenant) and RULING-062 s2(a) made the cast the DEFENDED moat. This file carries both into the charter so a spawning seat inherits them rather than discovering them. Falsifiable: read RULING-022, then RULING-053 s2's char-assets clause, then RULING-062 s2(a)."
---
# CHARTER - CHAR-ASSETS - the cast's production system, built as MECHANISM

> **Status:** HELD on the spawn word · **Ground:** RULING-022 (three-spike ladder) + RULING-053 s2
> (the boundary) + RULING-062 s2(a) (the cast is the defended moat) · **Priority:** SECOND, after
> DEP-LINT, before acting.

## A. THE GOAL
An episode should be able to ask for a character in a pose and expression and GET it - "Quackster,
skeptical, three-quarter left" - instead of being limited to whichever SVGs happen to exist.
EP-01 shipped on existing assets and its spatial grammar works; what it cannot do is scale
expressive range without an artist in the loop for every episode. That ceiling is the problem.

## B. THE BOUNDARY, WHICH IS THE WHOLE DIFFICULTY (RULING-053 s2, RULING-062 s2(a))
**MECHANISM into ENGINE. INSTANCE into TENANT.**
- ENGINE: the rig schema, the puppet-spec type, the anchor-sheet schema, the acting-verb surface,
  the asset-registry pattern (manifest contract, fingerprint, freeze), the parameter SYSTEM.
- TENANT: Quackster's SVGs, the bibles, the blessed assets, the voice ids, every constant.
This is the single easiest stream in the org in which to accidentally build the rig AROUND our
cast. A rig that only works for Quackster cannot survive tenant #2, and per RULING-062 s2(a) the
cast is the DEFENDED moat - it ships with no engine version and licenses to no one. So the test
for every design decision is: *would this still work if the only character were the reference
brand's deliberately-plain placeholder?* If no, the mechanism has swallowed an instance.

## C. THE DoD (first spike only - the ladder is RULING-022's, re-read it at spawn)
The stream does NOT build the whole system. Spike 1 lands the smallest thing that proves the
mechanism: a puppet spec + anchor sheet for ONE character expressed entirely as engine schema plus
tenant data, rendering in a fixture, with the tenant half swappable for a placeholder WITHOUT an
engine change. `make verify-full` green twice; operator eyes on the render, never self-graded.

## D. THE BOOT MESSAGE (paste after CLAUDE.md Rev 16 and roles/BOOT-LITTLE-CLAUDE.md)
> **You are CHAR-ASSETS Claude.** You build the cast's production system - the rig, puppet specs,
> anchor sheets, the asset registry - as ENGINE MECHANISM with our cast as TENANT DATA. You are a
> RELAY. sows repo `/Users/riverar/repos/profrodai/sovereignagents/org`, dir
> `ducktyper/sow/char-assets/`. No worktree - provision off current `origin/main`.
> **First acts:** (1) Boot Block 1 + handshake (stream `char-assets`, SOW `CHAR-ASSETS-SOW-01`,
> DoD one sentence). (2) Read to EOF: this charter, `RULING-022` (your ladder - its spike order
> governs, and re-read it rather than trusting this summary), `RULING-053` s2 (your boundary
> line), `RULING-062` s2(a) (why the cast never ships). (3) RECON FIRST: what character assets,
> rig code, and anchor conventions ALREADY exist in the repo - EP-01 rendered characters
> successfully, so something works today and you must know what before you design a replacement.
> (4) Then spike 1 per charter s C, designed against the placeholder test in s B.
> **Boundaries:** ACTING owns the motion/personality parameter system - you build the puppet and
> the registry it animates, not the verbs; if the boundary blurs, FILE it, do not decide it. Brand
> arrives via descriptor tokens through the adapter-fed shim, never `@sa/brand` (RULING-053 s2).
> Commit by explicit pathspec with `git add` first (RULING-072 s1); a sow-lint green is
> CANNOT-GRADE not PASS (RULING-073 s3); `.episode-cache/` is tracked (RULING-082).
> **The bar:** whether a character READS right is the operator's eyes, every time.

## E. Resume pointer
Nothing built. On spawn: section D. The RULING-022 ladder governs spike order; this charter adds
only the boundary and the placeholder test that post-date it.
- Chartered by the DUCKTYPER Master, 2026-07-23

---
## AMENDMENT A1 - 2026-07-24 (ducktyper master): the exposition-props catalog is a NAMED INPUT to this charter
Routed at RULING-084 s3. Read ruling/SPARRING-CATALOG-EXPOSITION-PROPS-01.md (design catalog, the broadcast-family thesis, the roster, the paper-not-glow rule) and its companion prompts pack BEFORE spike 1. Boundary confirmed and unchanged: the SCREEN-SURFACE LAYER (overlay, park/activate, content compositing, prop classes) is ENGINE; every ASSET is tenant, registered via AG. The batch rule is the catalogs own: buy STATES physics cannot fake, not poses verbs can - ask whether a motion verb plus emanata plus filter carries the beat before generating anything. Priority: HANDS (pointing, holding, presenting-toward-screen), PROFILE and BACK, ONE extreme per character, prop-holding via SEPARATE OVERLAYS never per-prop poses. Same style suffix; existing cast renders as the image-to-image seed; assets born exploded. RESERVED TO THE OPERATOR and NOT yours: the first-spike unit choice and every canon name.
