---
sow: covers
project: ducktyper
rev: a
n: 16
schema_rev: 17
incarnation:
created: 2026-08-18
updated: 2026-08-18
supersedes:
status: DESIGN
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
last_host: rodbot
issue_first: true
requested_by: "operator, live in-session 2026-08-18, on the real covers-full-corpus-v1
  batch grid (covers-SOW-15's own run): 5 specific fixable defects named, a 3-module
  technical proposal filed, RULING-300 charters the fix"
done_when: "NOT this SOW's own done_when -- this filing charters phase 1 only (field
  vectorization) for the next stream to pick up and close. Phase 1 is done when: a real
  side-by-side render (old pixel background vs new vectorized background) of the same
  seed is viewed directly and reads as flat colour bands with crisp edges, not blur;
  packages/covers or packages/motion (whichever the implementer reconciles as correct
  against existing module boundaries, per RULING-300 s6) gains a tested, deterministic
  field-to-vector-polygon module; the boxed-atmospherics-panel defect (Problem 3) is
  confirmed fixed by construction (full-bleed vector paint has no panel to box); episode
  939 is re-rendered and does not regress; a real render-cover-batch.mjs run (now fixed
  to default into $SA_MEDIA_ROOT, see item 0 below -- not the repo tree) produces a new
  grid for the next operator eye-verdict before phase 2 (saliency layout) starts."
restaufwand: 3   # unit: charter milestones remaining -- (1) render-cover-batch.mjs's
  # $SA_MEDIA_ROOT + relative-path fixes (item 0), (2) field-vectorization implementation
  # itself (proposal s1), (3) the phase's own real-render operator eye-verdict before
  # phase 2 may start. Not yet begun -- FLAT at introduction, not a trend yet.
next_three_acts:
  - "fix render-cover-batch.mjs's --out default to $SA_MEDIA_ROOT/renders/<name>, matching
     every other render target in the root Makefile (link-compiled/link-music/link-fonts/
     link-sfx, generated/covers, renders/comics) -- this is item 0, not an afterthought,
     because the exact same repo-tree-write mistake will recur on the very next full-corpus
     run otherwise (RULING-300 s1)"
  - "read RULING-297 in full (the base architecture) and RULING-300 in full (this charter,
     the 5 named defects, the priority order) before writing any code"
  - "implement covers-v3-technical-proposal.md s1 (field vectorization) ONLY -- do not
     start s2 (saliency layout) or s3 (DPP gate) in the same stream; RULING-300 s4 is
     binding on sequencing, each phase gets its own real render and operator eye-verdict
     before the next starts"
ledger: []
---

# covers-SOW-16 — v3 chartered: phase 1 (field vectorization) dispatch

## 0 — what this filing is and is not

This is a **charter**, not a completion record — `status: DESIGN`, no ledger entries yet.
It exists so the next stream picking up covers v3 work has one dispatch document with the
full context assembled, rather than needing to reconstruct it from RULING-300 + the
technical proposal + covers-SOW-14/15's own history independently.

**Scope of this SOW: phase 1 only (field vectorization, technical proposal §1) plus the
render-script `$SA_MEDIA_ROOT` fix.** RULING-300 §4's sequencing is binding: field
vectorization → saliency layout → relevance+DPP gate, each phase gated on a real,
operator-viewed render before the next phase starts. Do not scope-creep this SOW into
phases 2/3 — they get their own SOW once phase 1 lands and clears its own eye-verdict.

## 1 — required reading, in order

1. `projects/ducktyper/ruling/RULING-297-covers-v2-a-cover-is-a-frame-not-a-form.md` —
   the BINDING base architecture (frame-not-form, archetypes, the feed-distance gate, the
   acceptance discipline). Read this first; it is the authority, not the charter below.
1a. `projects/ducktyper/sow/covers/Charter-cover-system-v2-frame-not-form.md` — the
   original proposal RULING-297 was built from (the technical proposal's own
   `cover-system-v2.md` citation resolves here; it was found missing from disk when
   RULING-300 was first filed and supplied/filed retroactively the same session — see
   that charter's own §0 for the full provenance note). `status: SUPERSEDED` — read for
   context and the original archetype/feed-gate reasoning in the author's own words;
   where it and RULING-297 differ, RULING-297 wins.
2. `projects/ducktyper/ruling/RULING-299-covers-v2-archetypes-and-batch-merged-operator-approved.md`
   — the merge that made the full-corpus batch possible, and the sequencing-gate context
   (3-repo-split, profrodai) that this v3 work does not reopen.
3. `projects/ducktyper/ruling/RULING-300-covers-v3-vectorize-the-field-gate-the-void-relevance-over-distance.md`
   — this charter's own ruling. §2 has the full operator review verbatim (5 problems,
   exact episode numbers). §3 has the module-boundary reconciliation note. §4 has the
   binding sequencing. §5 has the acceptance discipline (939 must not regress, each phase
   gets a real render before the next starts).
4. `projects/ducktyper/sow/covers/covers-v3-technical-proposal.md` — the full technical
   spec (pseudocode, math, test lists) for all 3 phases. Implement §1 only for this SOW.
5. `projects/ducktyper/sow/covers/covers-SOW-14-v2-archetypes-rotation-texture-and-batch.md`
   — the prior stream's own real module-boundary decisions (`@sa/covers/coverFrame`'s
   `dominantHue.ts`, `titleFit.ts`, `texture.ts`'s `MaternResidual` reuse from
   `@sa/motion`) and the real bugs it found by rendering, not reasoning. Follow the same
   discipline: every claim below that can be checked against a real rendered pixel must
   be checked against a real rendered pixel.
6. `projects/ducktyper/sow/covers/covers-SOW-15-full-corpus-render-v1.md` — the batch run
   this whole charter is a response to. Also documents a real, previously-undocumented
   bug in `render-cover-batch.mjs`'s relative-path handling (separate from the
   `$SA_MEDIA_ROOT` violation — a relative `--out` breaks `remotion still`'s own props
   resolution because it runs with a different cwd than the launching script assumes).
   Both must be fixed as part of item 0 below.

## 2 — item 0: fix render-cover-batch.mjs's output routing (do this first)

Two real, confirmed defects in the script, both must be fixed before running any phase-1
batch, or the same violation and the same relative-path bug recur:

1. **`$SA_MEDIA_ROOT` violation**: the script's `--out` currently defaults to (or was
   invoked with) a repo-relative path, writing real render output directly into the
   repo's working tree. This violates standing doctrine, stated explicitly in
   `packages/office-hours-scenes/README.md` ("All rendered output goes to
   `$SA_MEDIA_ROOT/...` — never committed to the repo") and followed by every other
   render target in the root `Makefile` (`link-compiled`/`link-music`/`link-fonts`/
   `link-sfx` symlinks, `generated/covers`, `renders/comics/...`). Fix: default `--out`
   to `$SA_MEDIA_ROOT/renders/<name>` (fail loudly if `SA_MEDIA_ROOT` is unset, matching
   the Makefile's own `test -n "$$SA_MEDIA_ROOT"` guard pattern used everywhere else in
   that file). Do not silently fall back to a repo-relative path if the env var is unset.
2. **Relative-path props-resolution bug** (covers-SOW-15's own finding): passing a
   relative `--out` breaks `remotion still` because `execFileSync` runs it with
   `cwd: COMIC_ROOT` while the script computes `propsPath` relative to the launching
   process's own cwd — Remotion then resolves the props file against the wrong
   directory and fails with an opaque "not valid JSON" error. Fix at the root: resolve
   `--out` (and the props path derived from it) to an absolute path immediately on
   script entry, regardless of what form the caller passed.

Both fixes are small, mechanical, and load-bearing for everything else in this charter —
do them first, confirm with a real (small, `--limit`-bounded) batch run that output lands
in `$SA_MEDIA_ROOT` correctly, before starting the field-vectorization work itself.

## 3 — phase 1 scope (field vectorization only)

Per the technical proposal §1: smooth → normalize → posterize (K=3-5 quantile bands) →
marching-squares contour → RDP simplify → periodic-GP perturb → paint from brand palette
→ grain. Bake vector polygons into the cover IR, not raw field pixels. Deterministic from
`hash(episodeId, 'cover-field')`.

**Module placement**: the proposal sketches `packages/motion/src/field/`. Before
creating it, check whether this is better placed inside `@sa/covers/coverFrame`
(consistent with `dominantHue.ts`/`titleFit.ts`/`texture.ts`'s own precedent from
covers-SOW-14) or genuinely belongs in `@sa/motion` alongside `matern.ts` (which
`texture.ts` already reuses for a different purpose — arc-length-driven residual noise,
not a scalar field). Reconcile against the real repo, per RULING-300 §6 — do not follow
the proposal's sketch blindly if it conflicts with what covers-SOW-14 already
established. State the decision and why in this SOW's own ledger when filed.

**Existing field source**: `packages/dynamics/src/flowfields/perlin.ts` is the real,
current "dynamical system" that `backgroundRotation.ts` uses (via `@sa/dynamics`'s
`getRandomGradient`/`createRng`) and that the operator's Problem 1 complaint is about.
Confirm whether phase 1 vectorizes THIS existing field's own output, or introduces the
proposal's alternative GP/RFF field (§1.4) alongside it behind the `ScalarField`
interface the proposal names. Either is acceptable per the proposal's own text ("Both
work... Recommend supporting both behind one interface") — but state which was chosen
and why, backed by a real side-by-side render, not by an a-priori argument.

**Also fixes Problem 3 (boxed atmospherics panel) by construction** — full-bleed vector
paint has no panel to be boxed inside. Confirm this explicitly with a real render of one
of the specifically-named Problem 3 episodes (910, 900, 925, 940, or 981) before closing
this SOW.

## 4 — acceptance for THIS phase (RULING-300 §5)

- Real side-by-side render (old pixel path vs new vector path, same seed) viewed
  directly — must read as flat colour bands with crisp edges, not blur.
- Episode 939 (the named bar) re-rendered, confirmed not regressed.
- One Problem-3 episode re-rendered, confirmed the boxed-panel read is gone.
- A real batch run via the now-fixed `render-cover-batch.mjs`, writing correctly to
  `$SA_MEDIA_ROOT`, producing a fresh grid for the operator's own eye-verdict.
- Do NOT proceed to phase 2 (saliency layout) in this same stream/SOW. File a new SOW
  once phase 1's own eye-verdict lands.

## 5 — what this does not do

Does not implement saliency-constrained layout (proposal §2) or the relevance+DPP gate
(proposal §3) — those are phase 2 and phase 3, each their own future SOW per RULING-300
§4's binding sequencing. Does not author the ~40-tag episode vocabulary or the ~50-variant
semantic tags (that's phase 3 content-authoring work). Does not touch
`packages/covers/src/comicCover/` or `videoCover/` (unaffected, same boundary covers-
SOW-14 already established). Does not re-open RULING-291's 3-repo-split gate (stays
cleared per RULING-299).

— ducktyper Master (AGENT, RULING-206), 2026-08-18 (charter filing, not yet picked up by
a stream)
