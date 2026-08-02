# SOW — Phase BR: Speech-Bubble Redesign (Organic Balloons) — Rev B · MASTER-RATIFIED (pending census)

**Owner:** Phase FX (ratified, pending the BR-00 consumer census) · **Branch:** `feat/54-arxiv`
**Status:** approved to begin at **BR-00 recon**. No body geometry (BR-01) builds until the census
confirms the blast radius and the placement-distance cut lands. Supersedes Rev A (DRAFT).

This revision folds in master's ruling on all six questions plus the governing constraint that
precedes them. Master's binding language is quoted verbatim where load-bearing (§7.7: rulings are
quoted verbatim and treated as binding).

---

## 0. THE GOVERNING CONSTRAINT (precedes all six rulings): determinism

Master's load-bearing ruling, verbatim:

> "the organic-body geometry must be a deterministic, seeded function of the laid-out text — same
> text in, byte-identical spline out — with zero render-time randomness."

> "The 'low-frequency waves' and the anti-amoeba perturbations are *desirable* — but they must be
> derived from the text geometry (a hash of the word-break positions, say), never drawn from an RNG
> at paint time."

> "the spline is **derived, not optimized** — the same rule that governs the cinematographer."

**What this means for the build.** ComicChat is a *search-side* system: its balloon construction is
a greedy layout with deliberate render-time randomness ("a little randomness to each layout to avoid
the appearance of machine-generated regularity"). That randomness is the **one technique we do not
port.** It has no determinism contract; we have a transcript-golden contract that forbids exactly
that. A single `Math.random()` in the body path breaks every golden in every format simultaneously —
the §4 multi-format blast radius turned into a determinism bug.

The synthesis (from the LS vision doc, P.3): the richness that makes a balloon look hand-drawn comes
from the **text's own structure, hashed deterministically** — never from an RNG. Same text → byte-
identical spline, every render. This is the prime constraint; every BR-01 design choice serves it.

---

## 1. Where we stand

The side-tail program (Phase FX) built the **tail half** of this vision and it is committed: tails
aim at the speaker's head (`tailAnchorX`/`tailAnchorY`) and the join reads as one contour (seam-cover
depth, both axes). `ThoughtBubble` and `WhisperBubble` already exist as variant components, so the
type system is partially scaffolded. What's stale is the **body**: a `borderRadius: 18` rounded
rectangle. The tail work is the foundation the new body attaches to — not throwaway.

**Open foundation check (master ruling on the B-2 caveat):** the side-seam currently reads clean by
eye, but a 2–3px seam is below the resolution where eyeballing is trustworthy. Before BR-02 re-attaches
this exact tail to a *spline* body (where the defect would be even harder to see against a curved
contour), the side-seam must be **nailed to a number** with the probe harness (§3, BR-T). "Verify it
clean on the simple shape before the hard shape inherits it."

---

## 2. The reference craft (Comic Chat, paraphrased — port the LOOK, not the randomness)

Design north star is the SIGGRAPH '96 system (its §5), restated in our own words:

- **Spline body flowing around the laid-out text** — text laid out first; body is a tensioned spline
  computed outward from the text bounds with a margin (they used high-tension B-splines for moderately
  sharp bends).
- **Two anti-"amoeba" rules** — never dip inward toward one line only to swing out on the next;
  respond only to *larger* changes in the text outline, not every small turn.
- **Low-frequency richness** — gentle alternating control points along long straight runs.
  *In our build, derived from a hash of the word-break positions (§0), never an RNG.*
- **Tail from under the last text line**, curving toward the speaker (CCW from the left, CW from the
  right). We already aim the tip; BR-02 is the body-side attachment + curve.
- **Halos** — a white outline drawn *before* the body so the bubble pops off busy backgrounds; also
  what keeps a dashed whisper balloon legible.
- **Types** — speech (solid), thought (oval-chain tail, cloud-ish body), whisper (dashed + halo),
  shout (jagged; net-new — '96 left it unimplemented).
- **Routing channels** — reserve tail space when balloons share a panel. Lower priority for us today.

No text from the paper is reproduced; these are techniques restated for our own build. The one element
explicitly **not** carried over is the render-time layout randomness (§0).

---

## 3. The ratified plan — build order

Each cut is independent, render-gated, revertible, and follows installer doctrine (anchor-on-current-
bytes, stage-then-swap failure-atomic, `--uninstall`, marker-free, unique names). Order below is
master's, including the two pre-BR cuts and the BR-04 promotion.

### BR-00 — recon + baseline census (no code) — **IMMEDIATE NEXT STEP**
Enumerate **every** consumer of `SpeechBubble` across the monorepo (grep, not memory); capture a
per-format baseline still (the regression instrument); read the current text-layout/measurement path
the body must wrap; check whether `@sa/core` already owns a spline/Catmull-Rom helper; estimate the
size of the placement-distance cut (§ BR-P); assert no OV-shared file is touched. **This census is
load-bearing for ruling #1** (below) and **blocks its finalization** — the ownership/sign-off matrix
scales with the consumer set.

### BR-T — `sa-probe-harness` (tooling cut, FX-owned) — **before BR-01**
The probe→render→pixel-dump loop made first-class. Hard contract (master, verbatim):

> "it reports the loud color's raw bbox and the reference edge's raw position, and stops."

> "Any 'suggested fix' is advisory-only, clearly labeled as inference, and never auto-applied —
> because a measurement tool that guesses is a tool that can lie with authority, and you've already
> been bitten once."

Built before BR-01 because spline curves need rigorous sub-pixel verification (harder to eyeball than
rects). Cross-program-usable (WP/DF also gate on stills) but FX-owned. **First use: nail the B-2
side-seam to a number** (§1) before BR-02 inherits the tail.

### BR-P — placement-distance harmonization (separate FX cut) — **before BR-01 if small**
The orbit-distance-vs-cell-distance inconsistency (~0.28 head-y side-cell vs larger-radius orbit) is
*placement, not appearance* — `bubblePlacementUtils`/dispatcher, not body shape. Master: sequence it
**before BR-01** so BR's taste-passes judge against the *final* bubble position, not a position that
later moves. Recon its size in BR-00; if small it lands first; if not, it runs as a parallel track and
BR's stills are annotated "position provisional until BR-P lands."

### BR-01 — organic body geometry behind a feature flag (`organicBubble`, OFF by default)
The hard cut. Spline body derived deterministically from the laid-out text (§0); rounded-rect stays
the default so **every format is byte-identical until a format flips the flag**. Implements the spline
+ the two anti-amoeba rules + the hash-derived low-frequency waves.
**Acceptance — three gates, not hopes (master addition):**
1. **Stills render** — the body reads as organic/hand-drawn against the text-coverage fixture (short
   line, long wrapped line, multi-line).
2. **Determinism golden** — body path **byte-identical across two renders of the same text** (proves
   zero render-time randomness).
3. **Flag-OFF byte-identity** — with `organicBubble` OFF, output is **byte-identical to the rect
   baseline** (proves the blast radius is closed until a deliberate flip).
Gate 2 is the determinism guarantee; gate 3 is the blast-radius guarantee.

### BR-02 — attach the shipped tail to the organic body
Thread `tailAnchorX/Y` through the new body; re-verify aim + seam on the spline shape **with BR-T**
(the curved contour is exactly where the harness earns its keep). Inherits a side-seam already proven
clean on the rect (§1).

### BR-04 — halos (PROMOTED — lands right after BR-02, before BR-03)
White-outline-first render so bubbles pop off WP's living backgrounds. **Master moved this up:**
legibility-over-scenery is a *now*-problem the instant WP's atmosphere-full-bleed slice ships — an
un-haloed bubble over a living field is a legibility regression, not a missing polish item. **Cross-
program coupling (state explicitly): BR-04's priority is a function of WP's atmosphere-slice landing —
orthogonal in code, coupled in timing. The halo work tracks the WP slice, it does not lag it.**

### BR-03 — type variants on the organic body
Upgrade `ThoughtBubble` (oval-chain tail, cloud body) and `WhisperBubble` (dashed + halo) to the new
geometry; add `ShoutBubble` (jagged) net-new. Richness, not legibility — hence after halos. Each gated
on a per-type fixture.

### BR-05 — multi-bubble routing channels (optional / later)
Reserve tail space across multi-balloon panels. Deferred unless a fixture needs it.

### Flag flip (per format)
Once a format's stills are approved, that format flips `organicBubble` on — **for itself only**. FX
must not flip another format's flag (§4).

---

## 4. Ownership & sign-off — ratified PENDING census (ruling #1)

Master, verbatim: **"FX owns the primitive and the build; each format owns its flag-flip and sign-off."**
FX builds the capability behind an OFF default (the "lock" — upstream may change, downstream is byte-
identical until a format deliberately opts in); each consuming format ratifies its own flip on its own
stills; **FX must not flip another format's flag.** This is the lock model the program already runs on.

**Ratified-pending-census:** #1 is conditional on BR-00 confirming the consumer set. The consumer list
was inferred from cross-package-sharing history, not grepped (§5). If BR-00 finds a fourth consumer, or
finds `comic-slides` doesn't actually use this primitive, the sign-off matrix changes. Ownership is
grounded in the grep, not the history — so #1 is **not final until BR-00 reports.**

Approved with refinements (master):
- **#2 Feature flag** — approved; additive, OFF-by-default, per-format opt-in. Non-negotiable for a
  shared primitive; converts "reshape a primitive everyone uses" from a flag-day into an incremental,
  revertible, per-format migration.
- **#3 Spline dependency** — recon-gated; **determinism over provenance.** Prefer an in-repo helper if
  `@sa/core` already owns curve math (single-owner discipline, same convergence as `Rect`); a small
  hand-rolled B-spline/Catmull-Rom in `@sa/core` if none exists (easier to *guarantee* deterministic
  than a dep whose internals we'd audit); `d3-shape` only if the geometry proves beyond a small helper
  **and** its output is confirmed deterministic.
- **#4 Scope ordering** — body-behind-flag-first (BR-01) as the de-risker; **BR-04 halos promoted** to
  after BR-02 (see §3), tracking WP's atmosphere slice.
- **#5 Probe harness** — built first, FX-owned, report-pixels-and-stop (see BR-T).
- **#6 Placement** — separate cut, sequenced before BR-01 if small (see BR-P).

---

## 5. Unverified claims to resolve in BR-00 (⚠ — block-listed)

- ⚠ **Consumer list (BLOCKS ruling #1).** "comic-episodes / comic-slides / hud-sm-shorts render
  `SpeechBubble`" is inferred, not grepped. The ownership matrix scales with it; #1 is ratified-pending
  this census.
- ⚠ **Spline-helper availability** (gates #3) — does `@sa/core` already own curve math?
- ⚠ **Text-measurement path** — the body must wrap the *laid-out* text; read exactly how text
  dimensions are computed before BR-01 sizes a spline to them.
- ⚠ **Placement-distance cut size** (gates BR-P sequencing) — small → lands before BR-01; large →
  parallel track.
- ⚠ **OV isolation** — assert no cut touches `schema.ts` / `05-emit.ts` (expected clean; stated for
  the record).

---

## 6. Sequencing & cross-program notes

- **Land after Cut B is committed** (it is). BR builds on the committed tail.
- **Determinism is the prime gate** (§0): BR-01 carries a same-text-same-spline golden *and* a flag-OFF
  byte-identity golden, both blocking.
- **BR-04 halos couple to WP's atmosphere-slice timing** — orthogonal in code, coupled in schedule;
  the halo work tracks the WP slice, doesn't lag it.
- **Placement (BR-P) lands before BR-01** if small, so BR stills judge the final position.
- **Probe harness (BR-T) lands before BR-01** and first verifies the B-2 seam to a number.
- **DF / LS** orthogonal; **OV / `-6`** untouched (assert in BR-00).
- Per-format flag means BR lands incrementally — no flag-day across formats.

---

## 7. Operating protocol

Unchanged from the FX SOW §7 (no repo access; heredoc recon; tarball installers; the render is the only
verdict; APPLY ≠ COMMIT; stage specific files; escalate cross-program calls). This SOW adds the
determinism contract (§0) as a standing constraint on all body geometry, and records that master's
rulings here are binding and quoted verbatim.

**Immediate next action:** BR-00 recon (read-only) — consumer census (finalizes #1), spline-helper
check (#3), text-measurement path, placement-distance size (#6/BR-P), OV isolation. Nothing past the
OFF-by-default scaffolding builds until the census confirms the blast radius.
