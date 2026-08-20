---
sow: profrod-logo-normalize
project: ducktyper
n: 0
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-20
updated: 2026-08-20
supersedes:
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
requested_by: "operator, live in-session 2026-08-20: real defect observed
  directly in a fresh 974 render (comic-slides-bubbles-SOW-25) -- ProfRod's
  sweater logo reads 'doЯ' (mirrored) on at least one real variant. Operator's
  own framing, verbatim in substance: dedicated variants exist with the
  correct logo, but coverage is inconsistent across the roster; sizes and
  logo position are roughly consistent cast-wide; propose a programmatic,
  offline, cross-variant normalization script -- first compute available
  chest surface area per variant, strip the existing logo pixels, re-render
  the wordmark in a real font, only where surface area permits."
resolved_by: null
status: RULING-REQUESTED
lifecycle: ESCALATION
done_when: "N/A -- this filing is a charter/design-fork request. Sparring
  rules on approach; this filing does not itself decide or build anything."
next_three_acts:
  - "await Sparring's ruling: approach (surface-area-gated strip+rewrite,
     per-variant hand-fix, accept as-is, or something else), real
     technical parameters (what counts as 'enough surface,' what font,
     what strip/detection technique given the art is RASTER not vector --
     see s2 below), and scope (all 77 ProfRod variants, or a bounded
     first tranche, same discipline RULING-333/SPARRING-RULING-POSE-VOCAB
     already established for a different ProfRod-roster question this
     session)"
  - "once ruled: charter a build dispatch citing the ruling directly"
  - "the immediate, narrower comic-slides-bubbles-SOW-25 caption-
     truncation defect (a DIFFERENT, unrelated bug this same render
     surfaced) is being fixed separately, already dispatched -- not
     blocked by or bundled with this charter"
restaufwand: 1   # Sparring's own ruling -- this filing's own narrow scope
  # (recon + charter) is complete
ledger:
  - claim: real-defect-confirmed-directly-not-recalled
    state: FINDING
    commit: "N/A -- direct visual inspection + direct file reads, no code
      changed"
    check: "Master viewed comic-slides-bubbles-SOW-25's own fresh 974
      render directly: /Users/rodbot/Documents/SA_Media/renders/
      comic-slides/974-fixture-profrod-one-register-slides/974-fixture-
      profrod-one-register-slides_S1_linkedin-carousel.png shows ProfRod's
      sweater reading 'doЯ' -- mirrored, not 'Rod'. Independently confirmed
      via git diff that comic-slides-bubbles's own item 3/4 commits
      (7fc8a6c8, b24d00c6) never touched CharacterRenderer.tsx or
      characterLayout.ts (the files that would plausibly cause a
      character-flip bug) -- this is pre-existing, not introduced by that
      dispatch."
    gate: "direct Read of the rendered PNG; git diff 8a847df5..7fc8a6c8
      -- packages/comic-primitives/src/CharacterRenderer.tsx
      packages/comic-primitives/src/characterLayout.ts, both run directly
      by Master, zero hits confirming the files are untouched"
  - claim: the-art-is-raster-not-vector-a-real-constraint-on-any-fix
    state: FINDING
    commit: "N/A -- direct file reads, no code changed"
    check: "grep for a literal 'Rod' text run against
      packages/assets/src/assets/profrod/profrod-act-holding-trophy.svg
      found only base64-encoded binary matching the search string by
      coincidence inside encoded image data -- confirmed by grep -c
      '<image\\|xlink:href=\"data:image' on the same file, 1 hit. The
      character art (including the sweater logo) is a RASTERIZED image
      embedded in the SVG wrapper, not real SVG <text>/<path> vector
      content. This is a real, load-bearing constraint the operator's
      own proposed fix must account for: 'strip the existing logo and
      rewrite in another font' means real image-space operations
      (detect the logo region on the raster, mask/inpaint it, composite
      new vector or rasterized text on top) -- not a text-node
      find-and-replace. 77 total real SVG files exist under
      packages/assets/src/assets/profrod/ (find, counted directly) --
      the real scope this proposal would touch if applied cast-wide."
    gate: "grep + git diff, run directly by Master; find for the real
      variant count"
  - claim: full-defect-prevalence-not-yet-measured-named-not-assumed
    state: FINDING
    commit: "N/A"
    check: "This filing does NOT claim to know how many of the 77 real
      ProfRod variants show the mirrored/incorrect logo versus a real,
      correct dedicated variant -- only ONE instance (act-holding-trophy,
      the variant rendered in 974's own S1) was directly observed and
      confirmed this session. The operator's own framing states dedicated
      correct-logo variants exist but coverage is inconsistent -- this is
      relayed as the operator's own claim, not independently measured by
      Master before filing (a real, honest gap, named rather than
      papered over with an invented prevalence number)."
    gate: "N/A -- an explicit absence, stated so a reader doesn't assume
      more measurement happened than actually did"
---

# Charter — profrod-logo-normalize (RULING-REQUESTED)

## What this filing does

Relays a real defect found live this session (ProfRod's sweater logo
rendering mirrored on at least one real variant) together with the
operator's own proposed fix shape — a programmatic, offline,
surface-area-gated, cross-variant logo normalization script — as a
charter/design-fork request for Sparring. This filing does not decide an
approach or build anything; per this corpus's own standing discipline, a
cross-cast asset-authoring decision like this belongs to Sparring's own
design authority, the same reasoning that routed the Quackster
art-follow-on charter and the ProfRod pose-vocabulary selection algorithm
to Sparring earlier this same session.

## The defect, confirmed directly

Viewing `comic-slides-bubbles-SOW-25`'s own fresh 974 render (S1,
`profrod:act-holding-trophy` per the fixture's own cast) shows the
sweater's own wordmark reading **"doЯ"** — a horizontally mirrored "Rod."
Confirmed this is not something the concurrent `comic-slides-bubbles`
items 3/4 dispatch introduced: `git diff` against that dispatch's own two
commits shows zero changes to `CharacterRenderer.tsx` or
`characterLayout.ts`, the files that would plausibly cause a
character-facing-direction flip bug. This is a real, pre-existing,
out-of-scope-for-that-dispatch defect.

## The real technical constraint: this is raster art, not vector

Checked directly before proposing anything: the ProfRod character SVGs
under `packages/assets/src/assets/profrod/` (77 real files) embed a
**rasterized image** (base64-encoded, `<image>` element) as the actual
character artwork — confirmed by direct grep on a sample file. There is no
real `<text>` node reading "Rod" anywhere to find-and-replace. The
operator's own proposed fix — "clean the script from all Rods, rewrite
again in another font" — is correct in spirit but means real image-space
operations: detecting the logo's pixel region on the raster (likely via a
fixed relative bounding box, since the operator's own framing states
size/position are roughly consistent cast-wide), masking or inpainting
that region, then compositing new text (rendered via a real font, not
copied pixels) back onto the same raster at the same relative position —
only where a pre-computed available-surface check (the operator's own
"is there enough chest exposed" gate) permits it.

## The operator's own proposed approach, restated precisely

1. **Compute available surface first, per variant.** Some ProfRod poses
   don't have the chest fully exposed (arms crossed, holding an object in
   front, turned at an angle, etc.) — the script must detect this and
   skip (or handle differently) variants where the sweater's own logo
   region isn't cleanly available, rather than blindly applying the same
   fixed-region operation to every one of the 77 variants.
2. **Strip the existing logo from every variant that clears the surface
   check** — a real image-space removal/masking operation on the raster,
   not a vector edit.
3. **Rewrite the wordmark in a real, consistent font** — composited back
   onto the raster at the same relative position/size the operator states
   is roughly consistent cast-wide, so the fix reads as one coherent
   correction, not a patchwork.
4. **Offline, batch, not a runtime render-path patch.** This is asset
   preprocessing (mutating the committed SVG/raster source once), not a
   per-render fix — matches the operator's own explicit framing.

## What is NOT yet known, named plainly

How many of the 77 real variants actually show the incorrect/mirrored
logo versus a real, correct, already-dedicated variant is **not measured**
in this filing — only one instance was directly observed and confirmed.
The operator's own live framing states coverage is inconsistent across
the roster; this filing relays that claim rather than independently
verifying prevalence before escalating, since the operator's own
instruction was to file and ask Sparring to rule now, not to complete a
full cast survey first. If Sparring's own ruling wants a real prevalence
count before committing to an approach, that is real, cheap, separate
recon work (render or directly inspect all 77 variants, or a
representative sample) that can be chartered as this proposal's own first
step.

## The fork, for Sparring's ruling

1. **Approach**: build the surface-area-gated strip+rewrite script as the
   operator describes, or a narrower alternative (e.g., per-variant manual
   art correction for only the variants that actually show the defect,
   once measured — cheaper if prevalence turns out to be low), or accept
   the current inconsistency as a low-priority cosmetic gap given other
   open work this session (the Quackster art charter, the mator:lightning
   art-scale finding from the F1' grid review, both already named and
   queued).
2. **If the programmatic approach is ruled**: real technical parameters
   need Sparring's own design authority the same way `RULING-304`'s own
   filter thresholds and `SPARRING-RULING-POSE-VOCAB`'s own selection
   algorithm did — what counts as "enough surface" (a real, stated
   threshold, not an eyeballed guess), what font (matching this repo's
   own brand-descriptor type tokens, presumably, but stated explicitly),
   what masking/inpainting technique (a flat-fill rect over the old logo's
   own known region, versus a more sophisticated content-aware fill), and
   scope (all 77 variants in one pass, or a bounded first tranche with a
   measured prevalence count first — same discipline this session's own
   `RULING-333`/`SPARRING-RULING-POSE-VOCAB` used for a different
   ProfRod-roster question).
3. **Sequencing relative to other open ProfRod/Quackster art work this
   session** (the Quackster per-pose art charter, the mator:lightning
   scale finding): not pre-judged here, Sparring's own call whether these
   compose into one broader "cast asset quality" program or stay separate.

## Channel audit

The defect, the technical constraint (raster not vector), and the
operator's own proposed approach are filed here in full, verbatim in
substance. No chat-only decision — this filing is the escalation record,
addressed to Sparring per the operator's own explicit instruction to ask
Sparring to rule.

— DUCKTYPER Master, 2026-08-20
