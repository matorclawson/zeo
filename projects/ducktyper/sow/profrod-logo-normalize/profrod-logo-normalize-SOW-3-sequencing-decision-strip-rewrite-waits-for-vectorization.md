---
sow: profrod-logo-normalize
project: ducktyper
n: 3
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-21
updated: 2026-08-21
supersedes: 0
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
status: HELD
lifecycle: DESIGN-MEMO
requested_by: "operator, 2026-08-21, live in-session: on the mirror-text
  defect this chain already charters a flipSafe registry+solver fix for,
  the operator named a SECOND, complementary approach -- programmatically
  strip the baked 'Rod' text from every ProfRod variant, then rewrite it
  with the corpus's own real fonts, and stated this should happen once
  cast-art-pipeline's track 1 (PNG -> real SVG vectorization) lands,
  since removing/re-adding text is a trivial path-level operation on real
  vector geometry and a fragile pixel-level operation on raster PNGs."
resolved_by: null
done_when: "N/A -- this filing records a real sequencing decision, it
  does not perform the strip+rewrite work itself. The strip+rewrite
  charter's own done_when will be defined when it is actually dispatched,
  which this filing states should not happen before cast-art-pipeline
  track 1 (PNG->SVG vectorization) has landed real vector output for the
  ProfRod cast."
restaufwand: 2
ledger:
  - claim: strip-rewrite-is-a-second-complementary-fix-not-a-replacement-for-flipSafe
    state: FINDING
    commit: self
    check: "profrod-logo-normalize-SOW-2 (this same chain, filed
      2026-08-20) already names the real, undispatched flipSafe fix:
      a registry field + solver invariant so no flip=true/cssMirror
      reaches a flipSafe:false variant -- this stops the WRONG variants
      from being mirrored at render time, at whatever poses currently
      exist. The operator's new strip+rewrite instruction is a DIFFERENT
      layer: remove the baked text from the source art entirely so that
      MORE variants become safely mirrorable (mirroring a text-free
      sweater is harmless), reducing how much the flipSafe fix even has
      to gate. These are complementary, not either/or -- flipSafe should
      still land regardless of when/whether strip+rewrite happens, since
      flipSafe also protects against future variants that still carry
      baked text after strip+rewrite has run on the existing 77."
    gate: "N/A -- a design/sequencing note, no code changed by this filing"
  - claim: sequencing-decision-is-real-and-well-reasoned-not-arbitrary
    state: FINDING
    commit: self
    check: "Confirmed directly: all ~111 existing character SVGs
      (ProfRod 77 of them) are raster PNGs base64-embedded in an SVG
      wrapper (grep/decode, done earlier this session) -- NOT real
      vector art. Stripping baked text from a raster image requires
      either inpainting/erase-region work (real, error-prone, per-pixel)
      or accepting visible artifacting; stripping baked text from a real
      vector (post cast-art-pipeline track 1) is a structural operation
      on named/grouped path elements -- delete the text-group node,
      rewrite with a real <text> element in the corpus's own font. The
      operator's sequencing preference is technically sound, not just a
      convenience call."
    gate: "N/A -- reasoning check against this session's own earlier
      finding on the real asset format"
---

# SOW — profrod-logo-normalize, Rev 3 (sequencing decision: strip+rewrite waits for vectorization)

## What this filing does

Records a real operator sequencing decision on the ProfRod mirrored-logo defect
class, without performing any new build work. Two real, complementary fixes now
exist on this chain:

1. **`flipSafe` (SOW-2, already charter, still undispatched)** — a registry field +
   solver invariant stopping the WRONG variants from being mirrored at render time.
   Layer: render-time gating. Independent of vectorization.
2. **Strip+rewrite (this filing, new)** — programmatically remove the baked "Rod"
   text from every ProfRod variant's source art, then rewrite it with the corpus's
   own real fonts, so mirroring becomes structurally harmless for more variants.
   Layer: source-asset correction. Explicitly sequenced by the operator to happen
   **after** `cast-art-pipeline` track 1 (PNG → real SVG vectorization) lands real
   vector output for the ProfRod cast — because removing/re-adding text is a
   trivial, precise operation on real vector path/group geometry, and a fragile,
   artifact-prone operation on the raster PNGs every ProfRod variant is today.

## Why this is correctly HELD, not dispatched now

`cast-art-pipeline-recraft` (dispatched this session, in flight) is building track 1
(vectorization) for the first time — it has not yet landed real vector output for
any character, including ProfRod. Dispatching strip+rewrite before that lands would
mean building it against fragile raster geometry the operator has already said not
to use for this operation. This filing exists so the sequencing decision itself is
on record — not lost in chat — even though the dependent work isn't ready to start.

## What is genuinely open, in order

1. `flipSafe` registry+solver fix (SOW-2's own restaufwand) — independently
   dispatchable now, does not wait on vectorization.
2. `cast-art-pipeline` track 1 lands real vector output for the ProfRod cast
   (in flight, `cast-art-pipeline-recraft` stream).
3. Once (2) lands: a new strip+rewrite charter, scoped against real vector
   geometry — delete the baked text path/group, rewrite with a real `<text>`
   element in-corpus font, applied across all 77 ProfRod variants (or however
   many survive/are produced by the vectorization pass).

## Channel audit

The operator's own instruction is quoted and reasoned about directly above, not
paraphrased into something it didn't say. No chat-only decision — this filing is
the record.

— DUCKTYPER Master, 2026-08-21
