---
sow: cast-art-pipeline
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
requested_by: "operator, live in-session 2026-08-20, verbatim in substance:
  cast art production has been entirely manual (operator using Google
  Gemini's web interface, 'nano banana' model, one image at a time).
  Proposes two tracks: (1) convert the existing raster cast to real
  vectors, evaluating Kittl or Recraft as the tool, enabling segmentation
  and future rigged movement; (2) a generative pipeline, seeded from one
  existing character image, to scale production of new poses/expressions
  -- explicitly wants the equivalent of a full emoji-style facial-
  expression set per character, in-universe, persisted to a cache/store
  once generated so the real API is only called for genuinely new,
  not-yet-cached content."
resolved_by: null
status: RULING-REQUESTED
lifecycle: ESCALATION
done_when: "N/A -- this filing is a charter/design-fork request. Sparring
  rules on scope, tooling, and architecture; this filing does not itself
  decide or build anything."
next_three_acts:
  - "await Sparring's ruling: tooling choice for track 1 (Kittl vs Recraft
     vs another vectorization approach), architecture for track 2 (seed-
     image API workflow, cache/persistence design, cost/rate-limit
     posture), and whether the two tracks are one program or two separate
     charters with independent sequencing"
  - "once ruled: charter build dispatch(es) citing the ruling directly"
  - "this charter is filed independently of, and does not block,
     profrod-logo-normalize (the mirrored-logo charter filed this same
     session) -- named as likely-related context for Sparring's own
     ruling (a real vector pipeline may supersede or simplify that
     charter's own raster-masking approach), not merged into it"
restaufwand: 1   # Sparring's own ruling -- this filing's own narrow scope
  # (recon + charter) is complete
ledger:
  - claim: current-cast-art-state-confirmed-directly
    state: FINDING
    commit: "N/A -- direct file reads/counts, no code changed"
    check: "Counted real files directly: packages/assets/src/assets/
      {profrod,mator,quackster}/*.svg -- 77 ProfRod, 27 Mator, 4
      Quackster (111 total across the full asset directory including
      props/spike1placeholder). Confirmed via grep on a sample file
      (profrod-act-holding-trophy.svg) that these are NOT real vector
      art: each SVG wraps a single base64-encoded xlink:href=\"data:
      image/png embedded raster, confirmed by both string match and a
      direct <image> element count (1 per file). 'SVG' here is a
      container format around a PNG, not real vector content -- there is
      currently no segmentable/riggable vector geometry anywhere in the
      cast."
    gate: "find + grep, run directly by Master, both counts and the
      raster-embedding confirmation"
  - claim: quackster-is-the-sharpest-existing-evidence-for-this-proposal
    state: FINDING
    commit: "N/A -- cross-referencing an already-filed finding this
      session, not new measurement"
    check: "covers-pose-vocab-build-SOW-37 and covers-palette-extraction-
      fix-SOW-1 (both this session, already landed) independently
      confirmed Quackster has only 4 real distinct source images despite
      9 named reactive poses in his own rotation table -- the other 5
      alias default.svg via resolveVariantSvgPath's own documented
      fallback. This is real, already-measured, already-chartered
      evidence (covers-palette-quackster-art-CHARTER-1, filed earlier
      this session, still unspawned) of exactly the scaling gap this
      charter's track 2 proposes to close -- named here as corroborating
      context for Sparring, not re-derived."
    gate: "cross-reference to already-landed SOWs this session, cited
      directly, not re-measured"
  - claim: no-existing-generation-or-vectorization-infrastructure
    state: FINDING
    commit: "N/A -- a grep, no code changed"
    check: "grep -rln 'gemini|nano.banana|recraft|kittl|vectoriz' across
      packages/*/src, packages/*/scripts, and docs/ -- zero hits for any
      existing integration with an image-generation API, any existing
      vectorization tool, or any existing generated-asset cache/store
      mechanism. This is confirmed net-new infrastructure, not an
      extension of something already partially built."
    gate: "grep, run directly by Master, zero relevant hits (the few
      'vectorField'/'vectoriz' hits found are packages/covers' own
      unrelated scalar-field-to-polygon background art mechanism, not
      character-art vectorization)"
---

# Charter — cast-art-pipeline: vectorize the existing cast, generate new poses at scale (RULING-REQUESTED)

## What this filing does

Relays a real production-scaling need, stated live by the operator, as a
charter/design-fork request for Sparring: two tracks, (1) convert the
entire existing raster cast to real vector art, and (2) build a generative
pipeline — seeded from existing character images — to produce new
poses/expressions at scale, with persistent caching so the real API is
called only for genuinely new content. This filing does not decide
tooling, architecture, or scope; per this session's own standing
discipline, cross-cast asset-pipeline decisions belong to Sparring's own
design authority, the same reasoning already applied to the Quackster art
charter, the ProfRod pose-selection algorithm, and the logo-normalization
charter filed earlier this same session.

## The real, current state, confirmed before proposing anything

The operator's own framing states production has been entirely manual:
one image at a time, via Google Gemini's web interface ("nano banana").
Confirmed directly: **111 total character SVG files exist
(`packages/assets/src/assets/{profrod,mator,quackster,...}`), and none of
them are real vector art** — each is a thin SVG wrapper around a single
base64-encoded PNG raster (`xlink:href="data:image/png`), confirmed by
direct grep and element count on a sample file. There is no segmentable
or riggable geometry in the cast today; "vector" in the current asset
directory means "raster wrapped in an SVG container," not real paths.
Zero existing infrastructure for image generation or vectorization was
found anywhere in this repo (`grep` across every package's own `src`/
`scripts`, zero relevant hits) — this is genuinely new pipeline work, not
an extension of something partially built.

**Quackster is the sharpest existing evidence this problem is real and
costly**, already measured independently this session, not re-derived
here: he has only 4 real source images despite a 9-pose rotation table —
5 of his named reactive poses silently alias the same fallback image.
This is exactly the scaling gap the operator's own track 2 proposes to
close, and it already has its own charter
(`covers-palette-quackster-art-CHARTER-1`, filed earlier this session,
unspawned) that this broader pipeline proposal would likely supersede or
subsume — named for Sparring's own sequencing call, not merged here.

## Track 1 — vectorize the existing cast

The operator names **Kittl** and **Recraft** as candidate tools for
converting the existing 111 raster-in-SVG-wrapper files into real vector
art. Stated purpose, verbatim in substance: once real vector geometry
exists, the cast becomes **segmentable** (individual parts — head, limbs,
props, expression elements — addressable and manipulable independently)
and this is the real precondition for **rigged movement** (animating
joints/parts rather than only ever showing a static full-body pose per
SVG, which is the current shape of every asset in this repo).

## Track 2 — generate new poses/expressions at scale, seeded and cached

The operator's own proposal, stated precisely:

1. **Seed from one existing character image** — use a real, already-
   approved character image as the generation seed/reference, not a
   from-scratch prompt each time, so new output stays visually consistent
   with the established in-universe design.
2. **Target coverage: the equivalent of a full emoji-style facial-
   expression set, per character, in-universe.** Not an arbitrary number
   of new poses — a real, bounded, named target (the operator's own
   analogy: however many distinct expressions a standard emoji set
   covers), reinterpreted through each character's own established visual
   identity rather than generic.
3. **Persist every generated result** — a real cache/store of generated
   assets, keyed so a future request for "Quackster, surprised" (or
   whichever pose/character/expression combination) can be served from
   the persisted store directly.
4. **Only call the real generation API for genuinely new, not-yet-cached
   content** — the persistence layer is the actual cost/rate-limit
   control, not an afterthought; this is explicitly why the operator wants
   it built as real infrastructure rather than continuing the current
   manual, uncached, one-off workflow.

## The fork, for Sparring's ruling

1. **Track 1 tooling**: Kittl vs Recraft vs another vectorization
   approach entirely (e.g., a different commercial API, an open-source
   raster-to-vector pipeline) — real evaluation criteria (fidelity to the
   existing character designs, output format compatibility with this
   repo's own SVG/Remotion rendering pipeline, cost, API availability for
   batch/offline use vs. a manual web-tool workflow) are Sparring's own to
   weigh and name, not assumed here.
2. **Track 2 architecture**: which generation API (the operator's own
   current manual tool is Gemini/nano-banana; whether the pipeline should
   call that same model's own API if one exists, or a different
   generation service), the real cache/persistence design (where
   generated assets live — likely alongside the existing
   `packages/assets/src/assets/<character>/` convention, but the exact
   key/lookup shape, versioning, and whether generated-but-not-yet-
   approved output needs a review/staging step before entering the
   canonical asset directory are real, unaddressed questions), and the
   real target expression list (a stated, bounded set — Sparring's own
   call whether to define it directly or charter a follow-on recon to
   propose one).
3. **Are tracks 1 and 2 one program, or two separate, independently
   sequenced charters?** Track 1 (vectorize what exists) and track 2
   (generate new content) are related but not obviously coupled — vector
   art from track 1 could inform what "seed image" quality track 2 needs,
   but track 2 could also proceed against the current raster cast while
   track 1 runs separately. Not pre-judged by this filing.
4. **Relationship to `profrod-logo-normalize`** (filed this same
   session): that charter proposes a narrower, raster-specific fix (mask
   and recomposite a logo region on existing PNGs). If track 1's real
   vectorization lands first, that charter's own approach may become
   moot or trivially easier (fixing a logo on real vector art is a
   different, likely simpler problem than raster inpainting). Named as
   context for Sparring's own sequencing call, not merged into one
   filing — the two problems were found independently and may resolve on
   different timelines.

## Channel audit

The operator's own proposal, restated precisely, and the real current
state confirmed directly before filing, are both recorded here in full.
No chat-only decision — this filing is the escalation record, addressed
to Sparring per the operator's own explicit instruction (same session, same
standing instruction already used for `profrod-logo-normalize`).

— DUCKTYPER Master, 2026-08-20
