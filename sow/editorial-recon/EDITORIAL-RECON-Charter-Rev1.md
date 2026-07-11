# CHARTER — EDITORIAL-RECON: verify the Remotion adoption map against live bytes

**Created:** 2026-07-10 · **Status:** CHARTERED (read-only feasibility recon; spawns on ratchet unlock or Master's explicit go)
**lifecycle:** RECON

## What this is
A **read-only feasibility study**, the way DOCS-SORT started — it studies what already
exists before anything is proposed for build. Its input is Sparring's Remotion adoption
map (adopt-as-compiled-constraint, reject-as-artisan-workflow, already filtered). Its job
is NOT to implement any of it. Its job is to **verify each adoption's premise against the
current repo bytes**, because every claim the map makes about our codebase is — per the
proxy rule — an *instrument*, not the ground, until recon reads it. The deliverable is a
ranked, feasibility-graded implementation plan that tells Master which adoptions are
ready, which need scaffolding, and which are blocked by a premise that turns out false.

## Why recon-first (the SEAM lesson, applied pre-emptively)
Sparring's map is excellent filtering, but it asserts things about our code it hasn't
verified against current bytes: that `@sa/motion` holds a *closed* palette (that scene-local
one-off interpolations are already a nameable violation class); that the IR statically
exposes words-on-screen and element-timing for a lint to compute; that Speechmatics
`wordTimings` are already in the IR (so kinetic captions are "nearly free"); that panels
are clipped containers not `absolute-inset-0`; that the format vocabulary can carry a
per-canvas layout axis without disturbing SEAM's R6 formats atom. **Each of these is a
plausible claim that, if false, changes the adoption from "ready" to "needs a scaffolding
stream first."** SEAM was documented complete on a claim no one grep-checked engine-wide;
this recon exists so no editorial adoption is chartered on an unverified premise.

## The method (per adoption item: PREMISE → CHECK → GRADE)
For each item in Sparring's map, produce a finding of the form:
- **PREMISE:** the claim the map makes about our code (e.g. "@sa/motion is a closed palette").
- **CHECK:** the falsifiable, read-only verification against live bytes (grep/read, `file:line`
  cited — e.g. "grep @sa/motion exports; grep scene-local `interpolate(`/`spring(` calls
  outside the palette; count violations").
- **GRADE:** one of —
  - **READY** — premise holds; the adoption lands as a lint/schema/parameter/fixture with no
    prerequisite. (Estimate the landing shape: which file, which gate.)
  - **NEEDS-SCAFFOLDING** — premise partly holds; a prerequisite must land first (e.g. "the IR
    doesn't expose words-on-screen; a derived field or an IR query helper is needed before the
    lint can compute it"). Name the scaffolding.
  - **BLOCKED** — premise is false; the adoption as mapped cannot land without a redesign, or
    depends on work not yet done (e.g. kinetic captions need D2-A's voice port landed first).
    Name the blocker.
- **EVIDENCE:** `file:line` from pasted bytes. Unread = UNKNOWN, never graded from assumption.

## The specific premises to verify (Sparring's map, decomposed)
1. **Editorial verifier check family (A):** does the IR statically expose, per frame, the data
   each check needs? words-on-screen per text element; type size as %H; element-mid-animation
   count (a temporal-IR query — does the IR carry per-element animation windows?); scene length
   + internal beat changes; safe-area membership (do information-carrying elements carry a
   position the lint can test against y=300–1580?). CHECK each against the IR schema
   (`packages/episode-ir/src/schema.ts`, `SCHEMA_VERSION=8`). GRADE per check — some may be
   READY (safe-area if positions exist), some NEEDS-SCAFFOLDING (words-on-screen if text isn't
   frame-resolved in the IR).
2. **Seeded taste parameters (B):** is there a §27.5 parameter home (a frozen tuning-values
   surface) for pre-cue/pacing/easing/entrance/density to seed into, or does one need creating?
   Is the easing palette in `@sa/motion` actually CLOSED (the map's premise) — can a scene
   author a one-off ease today, or is the palette enforced? CHECK `@sa/motion` exports + grep
   for scene-local interpolation. This is also the **closed-palette audit** the map calls for.
3. **Micro-moments as a typed primitive (C):** does a primitive-category mechanism exist to add
   "micro-moment" as a budgeted, lintable category (≤24f, one element, 2–4/episode, ≤1 wink)?
   Where would the budget lint live? Is there a catalog/registry pattern (like @sa/intent's
   frozen vocabulary) to model it on? CHECK the primitives/intent architecture.
4. **HUD safe-area as a format fact:** can the format vocabulary carry a per-format safe-area
   band (y=300–1580 vertical), and does adding it touch SEAM's R6 formats atom? CHECK the
   formats schema + note for its designer (do NOT modify — flag the intersection).
5. **Kinetic captions premise:** are Speechmatics `wordTimings` actually present in the IR today
   (the map says the alignment is "already in the IR")? CHECK the IR for a wordTimings/alignment
   field. If absent, this is BLOCKED on D2-A's voice port (which owns that data) — name it.
6. **Panel-containment claim:** are comic panels clipped containers, or `absolute-inset-0` (the
   map's diagnosis that "every overlap bug comes from absolute-inset-0")? CHECK the panel
   render. If the claim holds, it's a §16-class finding; if panels are already contained, the
   map's premise is stale — note either way.
7. **lint-moments word-density/type-%H:** these are proposed as post-sprint additions to D1-B's
   lint-moments. CHECK that lint-moments' architecture (schema-derived, the D1 stream built it)
   can carry composition rules, and confirm they're OUT of D1-B's chartered scope (no mid-sprint
   growth — the map itself says post-sprint).

## Hard scope fences
- **Read-only. Zero mutation.** No lint written, no schema changed, no parameter seeded, no
  primitive added. This stream produces a graded plan; implementation is separately chartered
  per READY finding, on Master's ruling, after issue #1 (the ratchet).
- **Does NOT touch SEAM's R6 formats atom or SEAM-2's in-flight conversion** — where an
  adoption intersects brand/format work (safe-area → formats atom; any @sa/motion finding that
  overlaps SEAM-2's token conversion), FLAG the intersection for the owning stream, do not act.
- **Does NOT re-derive Sparring's filter.** The adopt-as-compiled / reject-as-workflow split is
  ratified; this recon verifies the *premises of the adopted items*, it does not relitigate
  what was adopted vs rejected.
- **Prioritize by the map's own sequencing** (safe-area → density lints → kinetic captions →
  micro-moments → verifier family), but re-rank by what recon finds READY vs BLOCKED — a BLOCKED
  item drops in priority regardless of the map's order.

## DoD
A ranked findings table: every adoption item from Sparring's map graded READY / NEEDS-SCAFFOLDING
/ BLOCKED against live bytes, each with its premise, its falsifiable check, its evidence
(`file:line`), and — for READY items — the estimated landing shape (which file, which gate, which
fixture). The closed-palette audit of `@sa/motion` delivered as a sub-finding (it's both an
adoption premise and a standing hygiene check). Master rules which READY items charter (post-issue-#1),
in what order, and which NEEDS-SCAFFOLDING items get their scaffolding chartered first.

## Governance
Recon-only, ratchet-gated for its *implementation* outputs (nothing it finds spawns build work
until issue #1 + Master's ruling). The recon itself is read-only study and can run parallel to the
sprint like DOCS-SORT's audit — it touches no code, no gate, no merge. Issue-first governs: it never
preempts the operator's content act. The motion-review protocol (§15.1) already landed as method and
is NOT part of this recon — it needed no verification (it's a technique over existing renders).
