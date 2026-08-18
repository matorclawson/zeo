---
ruling: "294"
title: "covers are thumbnails, not document fronts: two independent design-literate reviews
  confirm RULING-293's finding and deliver an implementable slot-based redesign (chrome/
  title/subject/face/badgeReserve, per-aspect geometry, hard title-length typing, an
  expression-set asset plan) -- chartered as the binding spec for episodeCover's next build,
  superseding RULING-293's looser 'go render the existing designs and see' conformance"
authority: operator
scope: "project:ducktyper"
status: SUPERSEDED
superseded_by: "297"
supersedes: RULING-293-covers-pass-collision-check-fail-the-eye-flat-not-comic-grade.md
requested_by: "operator, live in-session (2026-08-18), relaying two independent
  design-literate review documents against the same 4 rendered fixture covers (900, 943,
  954/962, 981) RULING-293 already flagged -- explicit instruction: 'This is about
  maximizing what we already have, and not to discard what we have, we have so many good
  components, the problem is that we are gluing them poorly and we lack taste and
  direction.'"
created: 2026-08-18
updated: 2026-08-18
landing_commit: self
binds: [covers]
binds-class: role
conformance: "covers' next SOW ships, in the sequenced order §5 specifies (composition
  before texture, per both reviews' explicit ordering warning): (a) a slot-based
  episodeCover template -- 4 named slots (chrome/title/subject/face) plus one reserved
  no-content region (badgeReserve) -- with per-aspect geometry tables for 9:16, 16:9, 1:1
  as specified in s2 below, ported into the actual live cover-render config contract
  (read the real bytes first per s0's directive, file drift if this doc and the bytes
  disagree rather than silently following either); (b) a hard-typed title contract (a
  builder returning Result/throwing on a title exceeding 5 words / 28 characters, not an
  auto-shrink-to-fit) plus a new `displayTitle` config field, separate from and never
  derived from the episode slug/fixture-name; (c) the face slot re-cropped to a bust
  (head+shoulders, ~30% of frame height in 9:16) at real visual weight, not the current
  full-body corner sticker -- step 1 of s5's sequencing may ship this step using the
  existing full-body sticker SCALED UP as an explicit placeholder, deferring the real
  expression-set asset work to its own later step, but must not ship the current small
  corner placement unchanged; (d) an assertion in the renderer that no slot's bounding box
  intersects badgeReserve, checked in code, not by eye; (e) the 200px accepts-criteria
  test (s7 below) run and recorded for at least one fixture before claiming any part of
  this done; (f) the paused covers-full-sweep-batch1-v2 stream (RULING-293's disposition,
  still binding) stays paused until this lands and clears its own fresh operator-reviewed
  small batch -- not resumed on the old rotation regardless of this ruling's own progress"
genre: ruling
---

# RULING-294 — covers are thumbnails: a slot-based redesign, chartered with exact geometry

> **SUPERSEDED by RULING-297** (2026-08-18, same day). A fourth relayed design review
> reframed the architecture entirely: covers render through the SAME engine pipeline as
> episodes (one-frame IR, same renderer), not a slot-form filled from a subject-device
> library. RULING-297 §0 names the real cause this ruling's own execution (`covers-SOW-10`,
> `covers-SOW-11`) exposed: a slot system with no novelty-FORCING mechanism still produces
> sameness, because nothing stops the cheapest device from being reused. RULING-297
> explicitly reverses this ruling's §3 "shrink chrome" instruction as a named mistake, and
> retires the standalone-renderer architecture in favor of covers-as-one-frame-episodes.
> This ruling's own geometry-correctness discipline (the badgeReserve intersection
> assertion, RULING-294 §9's process fix pointing future edits at the real code check) is
> explicitly KEPT, not undone — only the top-level architecture changes. Kept on disk per
> this corpus's own supersede-don't-delete discipline.

## 0 — provenance

RULING-293 (same day, superseded by this ruling) found the same defects reported here
independently, from my own direct viewing of 900/943/954/962: dead whitespace consuming
much of the frame, a small corner-placed character sticker, a single flat diagonal color
block as the only compositional device, and — critically — that RULING-290's real fix
(collision detection) solved *distinctness-by-token* without solving *distinctness-by-eye*.
RULING-293's own conformance line stopped short of a real spec: it asked for the existing
`comicCover/designs/` set (`HeroSpotlight` etc.) to be rendered and judged, without
prejudging whether porting or redesigning was right.

Two design-literate reviews arrived after RULING-293 landed, converging independently on
the same root diagnosis and going further: **these are being built as document covers when
they need to work as video thumbnails** — a distinction with concrete, geometric
consequences, not just a tone note. Both reviews independently name the exact same four
defects (dead canvas, cropped/corner-only character, title overflow, zero subject
information) against the exact same fixtures, which is real corroboration, not a single
opinion repeated. The second review goes further and delivers implementable geometry:
named slots, fractional per-aspect coordinate tables, a hard title-length type contract,
an expression-set asset plan, a reserved no-content region for platform UI, and ordered
acceptance criteria. **This ruling adopts that spec as the binding conformance target.**

This also corrects RULING-293's own working assumption: rendering `HeroSpotlight` and
judging it would NOT have been sufficient. Read against this spec, `HeroSpotlight` (per
RULING-293 §1's own description: "hero-scale character... title... issue marker") still
uses a corner/single-hero character placement without a described "subject object" distinct
from the character, and does not obviously separate a bust-scale expressive face from a
full-figure pose. It may still be useful raw material (the atom-ring ornament, the
torn-flag diagonal, the issue-marker device are all real, reusable chrome elements) but
"port an existing design" was never going to clear this bar on its own. The operator's own
framing on relay is exact: **"maximizing what we already have... we lack taste and
direction,"** not "throw it out." §6 names concretely what from the existing corpus is
kept.

## 1 — what a cover is for (the frame that drives every geometry decision below)

Viewing conditions: ~200px wide, on a phone, under one second, in a grid beside twenty
competitors, seen by someone who has not decided to care yet. These are lead magnets for
4-figure cohort sales — "looks templated" is a direct revenue signal, not an aesthetic
complaint.

Consequences: one focal point; legible at 10% scale; one idea, not a summary; an unresolved
question (curiosity, not description). A document-cover assumption — the reader already has
the object in hand and has decided to engage — is exactly the assumption every current
`episodeCover` design makes, and exactly what has to change.

## 2 — the slot system

Four named slots, one reserved region. **`chrome` and the general grammar are fixed across
episodes; `title`, `subject`, and `face`'s expression vary.** This split is deliberate: fixed
elements give feed-level recognizability (the thing that makes a channel's thumbnails read
as one brand); varying elements give real per-episode uniqueness. **Uniqueness must come
from `subject` — a real, nameable object representing the episode's idea — not from
randomized decoration** (color/particle-density/wedge-angle randomization reads as noise,
not as "a different episode"; this is the single most load-bearing rule in this ruling).

| Slot | Varies? | Contents |
|---|---|---|
| `chrome` | Fixed | Category label, file №, wedge shape, palette |
| `title` | Varies (content) | 3–5 words, viewer-facing, never the fixture slug |
| `subject` | **Varies (the uniqueness mechanism)** | One nameable object representing the episode's idea, native sticker-cutout style |
| `face` | Varies (expression only) | Character bust crop, not full-body |
| `badgeReserve` | N/A — no content permitted | Reserved for platform UI (YouTube's duration badge) |

`face` and `subject` overlap by design in 9:16/1:1 (bust sits in front of the subject
object); z-order back-to-front: `subject`, `face`, then `chrome`/`title` on top of both.

### 2.1 Geometry — 9:16 (fractions of frame `W`/`H`, origin top-left)

| Slot | x | y | w | h |
|---|---|---|---|---|
| `chrome` | 0.045 | 0.025 | 0.910 | 0.062 |
| `title` | 0.045 | 0.112 | 0.910 | 0.180 |
| `subject` | 0.045 | 0.325 | 0.910 | 0.367 |
| `face` | 0.045 | 0.604 | 0.555 | 0.371 |
| `badgeReserve` | 0.667 | 0.858 | 0.289 | 0.063 |

### 2.2 Geometry — 16:9 (least vertical room: title drops to one line, subject/face sit side by side)

> **AMENDMENT (2026-08-18, post `covers-SOW-10`):** this table has no live `episodeCover`
> aspect to attach to — `EpisodeCoverAspect`/`AspectRatio`/`still-cover.mjs`'s own `--ratio`
> validator are all fixed at exactly `1x1`/`4x5`/`9x16`; 16:9 belongs to `videoCover`
> (confirmed independently, `HeroSpotlight.tsx`'s own header: "the 16:9 aspect belongs to
> video thumbnails, not animated-comic covers"), which this ruling and its charter place
> explicitly out of scope. **This table is PRESERVED, unused, as reference geometry for a
> future `videoCover` slot-system charter** — not wired into `episodeCover`, not deleted.
> `covers-SOW-10` (RULING-294's own first build) correctly did not fabricate a 16:9 render
> path that does not exist; this was a scoping mismatch in the ruling, not a build defect.

| Slot | x | y | w | h |
|---|---|---|---|---|
| `chrome` | 0.028 | 0.050 | 0.943 | 0.114 |
| `title` | 0.028 | 0.215 | 0.500 | 0.329 |
| `subject` | 0.028 | 0.595 | 0.500 | 0.354 |
| `face` | 0.557 | 0.215 | 0.414 | 0.734 |
| `badgeReserve` | 0.830 | 0.860 | 0.145 | 0.100 |

### 2.2a Geometry — 4:5 (AMENDMENT, added 2026-08-18)

> This ruling originally gave no 4:5 table despite 4:5 being a real, live `episodeCover`
> aspect (`still-cover.mjs --ratio=4x5`). `covers-SOW-10` correctly caught the gap and
> derived a stopgap via per-field linear interpolation between §2.1 (9:16) and §2.3 (1:1) —
> flagged, not silently shipped as canonical. The numbers below are that same interpolation
> approach (weight 0.457 toward 9:16 by the aspect-distance metric, `1.0`→`9/16`), run
> against the CORRECTED §2.3 `face` height, computed and checked programmatically by
> Master (not eyeballed): the first pass of this correction (an earlier version of this
> amendment) ALSO overlapped `badgeReserve` — plain interpolation does not preserve
> non-intersection any more for Master's numbers than it did for the stream's, confirming
> the stream's own finding a second time independently. The `face` row below has the same
> minimal height-only clamp applied (margin 0.02 above `badgeReserve`'s top edge),
> re-verified clear by direct arithmetic before being recorded here.

| Slot | x | y | w | h |
|---|---|---|---|---|
| `chrome` | 0.048 | 0.039 | 0.904 | 0.090 |
| `title` | 0.048 | 0.168 | 0.904 | 0.213 |
| `subject` | 0.048 | 0.423 | 0.711 | 0.408 |
| `face` | 0.371 | 0.551 | 0.419 | 0.288 |
| `badgeReserve` | 0.741 | 0.859 | 0.211 | 0.077 |

### 2.3 Geometry — 1:1 (diagonal read: title across top, subject/face on the baseline, face narrows to head-only)

> **CORRECTION (2026-08-18, post `covers-SOW-10`):** the `face` row below is corrected from
> this ruling's original filing. The original gave `face: y=0.506, h=0.443` (bottom edge at
> `y=0.949`), which genuinely overlaps `badgeReserve` (`x=0.804-0.950, y=0.858-0.947`) — an
> arithmetic/transcription error in this ruling itself, independently re-derived and
> confirmed by Master (`overlap_x=0.146, overlap_y=0.089`, both positive — a real
> intersection, not a rendering artifact). `covers-SOW-10`'s own `assertNoBadgeReserveIntersection`
> test caught this before shipping and applied a minimal clamp (shrink `face.h` only, `x`/`y`/`w`
> untouched, so the bottom edge clears `badgeReserve`'s top edge with a small margin). That
> clamp is confirmed correct and is now this table's canonical value — the row below IS the
> corrected number, not the original.

| Slot | x | y | w | h |
|---|---|---|---|---|
| `chrome` | 0.050 | 0.050 | 0.899 | 0.114 |
| `title` | 0.050 | 0.215 | 0.899 | 0.241 |
| `subject` | 0.050 | 0.506 | 0.544 | 0.443 |
| `face` | 0.646 | 0.506 | 0.304 | 0.332 |
| `badgeReserve` | 0.804 | 0.860 | 0.146 | 0.089 |

**Do not compose once and crop between aspects** — build per-aspect geometry tables (as
above) and select by aspect, the same discipline `HeroSpotlight`'s own `classifyAspect`
already follows structurally (per RULING-293 §1's read of that file) — extend that pattern,
don't invent a second one. A crop-based approach is the direct, named cause of `962`/`900`'s
cropped-feet defect (RULING-293 §0, corroborated independently by both reviews against the
same two fixtures).

## 3 — slot specifications

**`title`.** Hard ceiling 5 words / 28 characters, enforced in the type (a builder
returning a typed failure on over-length input, not a lint warning and not a
shrink-to-fit) — an over-long title must be a build-time failure, never a silent overflow
or a silently shrunk, unreadable line. Needs its own `displayTitle` config field, separate
from and never derived from the episode slug/fixture-name (`"FIXTURE — MATÉRN-3/2
RESIDUAL, FOUR CHANNELS, BAKED"` is an internal identifier; a viewer-facing title asks a
question or states a claim in plain language). Auto-fit type size only within a narrow band
(~0.75×–1.0× of the slot's natural size); text must stay entirely inside its color field —
if the color field doesn't contain the title box, reflow the color field, not the text.

**`subject`.** One nameable object in the sticker-cutout house style, rendered natively —
never a screenshot, never a stock icon. If no clear subject object can be named for an
episode, that is a signal the episode's core idea isn't sharp enough for a thumbnail yet —
escalate rather than filling the slot with decoration.

**`face`.** Bust crop (head + shoulders), sized so the head reads at 200px width (~30% of
frame height in 9:16) — not the current full-body sticker. Needs an expression set,
authored once and reused forever (`neutral`/`puzzled`/`alarmed`/`delighted`/`deadpan` — five
assets is the concrete starting count both reviews independently converged on). This is
named explicitly as the highest-compounding single asset investment in this whole
redesign — character-expression IP, not engine capability, and it pays out on every future
episode once built. `expression` becomes a cover-config field; default `neutral` only if
truly unspecified, but prefer requiring it explicitly per episode.

**`chrome`.** Keep the existing archival system (category label, `FILE №`, wedge) — it is
real, working, and is the cross-episode consistency signal for a feed. Shrink its visual
weight (~60% of current) so it stops competing with the focal point.

**Curiosity mark (optional, config-driven).** A small, deliberately unexplained marker
associated with `subject` (a circle on an anomaly, an arrow at something not yet
interpretable) — the one element permitted to break the brand palette (a red used nowhere
else, so it always reads as "look here"). Not mandatory per episode, but named as real
click-value left on the table when omitted.

**`badgeReserve`.** No slot's content may enter this rect (reserves the corner platforms
overlay their own UI onto — concretely, YouTube's duration badge, which is exactly where
the character sits today in `962`/`900`). Assert this in the renderer, not by eye —
conformance §(d) above.

## 4 — placement discipline (brand vs. engine boundary, RULING-053/RULING-091 continuity)

| Concern | Lives in |
|---|---|
| Slot geometry tables (§2) | Cover renderer package (engine) |
| Palette, wedge angle, type scale, category vocabulary | Brand token source — injected, never inlined |
| Expression assets | Character asset library, alongside existing stickers |
| Any procedural-texture math (§5's deferred item) | A pure package, no brand, no React |

Apply this test to any line of the implementation: *would this render correctly for a
second, differently-toned brand by swapping one descriptor value, or would someone have to
edit code?* If the answer is "edit code," a brand fact got inlined where an engine
parameter belongs — the same discipline RULING-053 ("THE ONE RULE") and RULING-091 already
bind this repo to, applied concretely to cover geometry/texture parameters for the first
time.

## 5 — sequencing (composition before texture — do not reorder)

1. **Slot system, three aspect geometries, one real fixture.** No new texture, no new
   expression assets yet — use the existing full-body sticker scaled up as an explicit
   placeholder for `face`. This is conformance (a)-(c)'s minimum bar.
2. **Run the 200px test and a small feed mock (§7).** Get a real operator eye-verdict
   before building further — this is the actual gate, not a formality.
3. Expression set (five bust crops).
4. Subject objects authored for the live episode backlog.
5. Curiosity mark wired as a real config field.
6. **Procedural texture, deferred and ordered:** wedge-contour perturbation (Gaussian
   process over arc length, periodic kernel matching contour length so it closes without a
   seam — the highest-value single texture application, directly on-thesis for the
   sticker-cutout house style) first; blue-noise (Poisson-disk) particle scatter second
   (not a GP, worth doing regardless — current scatter clumps under uniform random
   sampling, visible in `900`'s lower-left); a correlated 2D field modulating particle
   scale/rotation/opacity third (independent per-particle jitter reads as a bug; a
   correlated field reads as a decision). **Texture amplitude ceiling is far tighter than
   the motion-residual work RULING-285/289 already tuned and the operator already
   approved** — a video frame hides artifacts in 33ms on screen; a thumbnail is stared at
   and amplifies them. Tune texture at 200px, the actual viewing condition, not at full
   delivery resolution (the opposite instinct from motion tuning — name this explicitly to
   whoever builds it, since the natural move after motion work is to reuse that tuning
   protocol unchanged, and it would overshoot here).

**Do not build step 6 before steps 1-2 land and pass.** Both source reviews independently
and explicitly warn against this ordering mistake — texture on an unfixed composition
polishes the wrong layer.

## 6 — what is kept from the existing corpus (explicit, per the operator's "don't discard" instruction)

- The archival chrome system (category label / `FILE №` / wedge shape) — real, working,
  kept, just resized (§3).
- The `pickDesignFrom` shared registry pattern (`covers-SOW-7`) — the selection mechanism
  is not what's wrong; what it selects between is.
- `comicCover/designs/HeroSpotlight.tsx`'s torn-flag diagonal treatment, atom-ring
  ornament, and issue-marker-as-visual-peer idea — real, reusable chrome devices, candidates
  for the redesigned `chrome`/`subject` slots rather than being deleted.
- The character sticker asset itself (Rod) — kept, re-cropped (full-body → bust) and
  expanded (single neutral expression → five-expression set), not replaced.
- `verify-cover-variant-collisions.mjs` (RULING-290/covers-SOW-7) — still a correct,
  necessary check; this ruling adds a stricter, human-eye-aligned bar on top, not a
  replacement for it.
- The all-important underlying finding driving §5's sequencing (composition before
  texture) is itself an extension of RULING-285/289's own already-approved discipline for
  the motion-residual work — same "prove the big structural thing first, tune the subtle
  thing after, at the actual viewing condition" shape, applied to a new surface.

## 7 — acceptance criteria (all required, not a subset)

1. **The 200px test.** Export at 200px wide, view on a phone. Within one second: the eye
   lands on one thing, and a viewer can tell roughly what the episode is about. Either
   failing means composition is not finished; texture will not rescue it.
2. No slot's bounding box intersects `badgeReserve` — asserted in code.
3. No element crosses the canvas boundary (no clipped feet/limbs).
4. Title fits entirely inside its color field, at every aspect, for the longest permitted
   title (28 characters / 5 words).
5. Over-length titles fail at build time, not at render time.
6. All three aspects render from the same config, no manual per-aspect adjustment.
7. Byte-identical output across two runs of the same config (same episode → same cover,
   deterministic — matches this repo's standing freeze-time/byte-identity discipline
   elsewhere, e.g. RULING-091 §3a).
8. A fixture cover exists exercising every slot, plus a negative case (no curiosity mark,
   shortest legal title).
9. **A feed mock**: at least 8 covers from 8 different episodes, side by side at 200px.
   Must read as one consistent set AND as 8 distinguishable episodes simultaneously — the
   test that specifically catches "unique" degenerating into merely "inconsistent," the
   opposite failure mode from RULING-290's original one.

## 8 — what this does NOT do

Does not mandate deleting `DossierRow`/`SignalSplit`/`HeroSpotlight`/`EnsembleStage`/
`TypographicDrama`/legacy `ComicCover.tsx` — reusable devices from any of them may feed the
new slot components per §6; wholesale deletion is not chartered. Does not touch
`comicCover`'s or `videoCover`'s own live pipelines (this is `episodeCover` / numbered-
episode-thumbnail scope only, same boundary RULING-293 already drew). Does not authorize
resuming the paused `covers-full-sweep-batch1-v2` stream — conformance (f) keeps RULING-293's
pause binding until this lands and clears its own operator-reviewed batch. Does not bump
`SCHEMA_VERSION` / the IR schema — if implementation finds it needs to, that must stop and
escalate rather than proceed (a bump has to queue behind the already-planned overlay 8→9
per the dispatch-time instruction this ruling incorporates); this should be a cover-config
contract change only.

## 9 — AMENDMENT LOG (2026-08-18, post `covers-SOW-10`)

`covers-SOW-10` (the first real build against this ruling) filed 3 items of restaufwand
against this ruling's own §2 tables, all now resolved here, all independently re-derived
by Master rather than accepted on report:

1. **§2.2 (16:9) has no live `episodeCover` home.** Confirmed real — kept as unused
   reference for a future `videoCover` charter, not wired anywhere. Not this ruling's error;
   a scope mismatch, now annotated in place.
2. **§2.3 (1:1) `face` genuinely overlapped `badgeReserve`** in this ruling's own original
   numbers. Confirmed independently by Master (`overlap_x=0.146, overlap_y=0.089`, both
   positive). `covers-SOW-10`'s shipped clamp (shrink `face.h` only) is correct and is now
   this ruling's own canonical §2.3 `face` row — the table above already reflects the fix,
   not the original error.
3. **§2.2a (4:5) did not exist at all.** Added here. Notably, Master's FIRST attempt at
   writing this amendment made the identical mistake `covers-SOW-10` already diagnosed —
   naive per-field linear interpolation between two individually-clean tables does not
   preserve non-intersection — and produced a SECOND overlapping `face`/`badgeReserve` pair,
   caught only by actually running the arithmetic rather than trusting the interpolation
   process. The table now in §2.2a is the clamped, re-verified-clear result. Recorded here
   as a real, honest instance of exactly the failure mode this whole ruling exists to
   prevent (a plausible-looking number nobody actually checked) — corrected before landing,
   not after.

All three tables (9:16 unmodified, 1:1 corrected, 4:5 added) independently re-verified
badgeReserve-clear by direct coordinate arithmetic as of this amendment, not by re-reading
the stream's own claim. Independently re-swept a second time by zero-employee-c9 (all 4
slots × both amended tables, not just the previously-flagged `face` row) — zero further
intersections found.

**Process fix, not just a data fix:** the same interpolation-does-not-preserve-
non-intersection mistake was made twice independently (once by `covers-SOW-10`, once by
Master's own first amendment draft) and caught only by hand-running coordinate arithmetic
each time. That is not a durable verification method — a ruling's geometry tables will be
edited again, and hand-rederivation does not scale and does not reliably get re-run.
**`packages/covers/src/episodeCover/slots.ts`'s own `assertAllAspectsBadgeReserveClean`
(covers-SOW-10) is the actual source of truth going forward** — any future edit to this
ruling's §2 tables must be re-verified by running that function (or its test,
`slots.test.ts`) against the proposed numbers BEFORE the ruling text is considered final,
not by a human re-deriving overlap arithmetic by hand. This ruling's own numbers were
correct here only because Master happened to check; the next editor should not have to
get equally lucky.

## CHANNEL AUDIT

Both source review documents are relayed verbatim from the operator in-session and are
reproduced in substance (not paraphrased into vagueness) throughout §§1-7 above — geometry
tables are transcribed exactly, not approximated. RULING-293's own direct-viewing findings
(900/943/954/962, viewed by me, not taken from a stream's report) are cited as
corroboration, not superseded evidence. The claim that `HeroSpotlight` alone would not have
cleared this bar is reasoned from RULING-293 §1's own description of that file plus this
ruling's slot criteria — flagged as reasoning, not a fresh independent render (that render
still has not happened, per RULING-293 §1's contention-caused failure; whoever builds
against this ruling should render early and often against real fixtures, not just follow
the geometry tables blind).
