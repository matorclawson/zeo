---
ruling: "342"
title: "Episode renderer (9:16 Remotion pipeline) runs a THIRD, separate,
  older bubble/text-wrapping implementation than the comic-slides solver
  RULING-337/338/341 already fixed twice over -- confirmed independently
  by Master via direct frame inspection: real, garbled, mid-sentence
  bubble TEXT TRUNCATION on multiple frames of episode 004 (Rod's line
  cut at 'engineers flag constantly. A'; Rod's line cut at 'Private, for
  something only'; Quackster's line garbled to 'Facts that should travel
  travel. Facts that shouldn't'), a typewriter caret baked into a hold
  frame, a bubble clipped at the frame edge, tails entering heads, and
  the SAME mirrored 'boЯ' cover-text defect RULING-341 just named for
  comic-slides, now confirmed on the episode cover too -- proving the
  flip lives in a shared sticker-draw layer, not a per-product bug.
  RULES: the episode renderer adopts @sa/comic-primitives/bubble as the
  ONLY bubble producer org-wide (no separate implementation), a
  transcript-equality gate (hold-frame text must equal script text,
  verbatim, mechanically checked), a splitter that splits into sequential
  bubbles rather than truncating, a det(transform)>0 mirror-safety
  assertion at the shared sticker-draw layer (fixes both products at
  once), an in-world info-prop system replacing floating UI chips, and
  world-density fixes (dressSlide/laneTint reuse, per-band 9:16 staging).
  Dispatch order per the review's own ranking: text-integrity first
  (wrong words on screen outrank everything visual), the mirror
  assertion second (one fix, both products), the shared bubble engine
  third, the info-prop and world-density work after."
authority: master
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "operator, 2026-08-21: relayed a fourth detailed technical
  review (unattributed prose, no landing commit, no filed source) this
  session, this time on the animated-episode pipeline rather than
  comic-slides. Provenance checked per this session's own established
  process: asked org-2d (confirmed ducktyper-lane Sparring seat) directly;
  busy/no reply by the time this seat's own independent verification
  completed. Given DIRECT, LIVE reproduction of the review's most
  serious claims (real garbled/truncated dialogue text, confirmed
  against the actual rendered midpoint stills on disk, not the review's
  own prose alone), this Master seat files under its own authority
  rather than block indefinitely -- the same fallback used for
  RULING-337/338/341 this session."
created: 2026-08-21
updated: 2026-08-21
landing_commit: self
folds_into: projects/ducktyper/sow/rasa-episode/
conformance: "Master independently viewed the actual rendered midpoint
  stills at $SA_MEDIA_ROOT/renders/episodes/004-skill-tool-boundaries/
  midpoints/ directly (not the review's own cited evidence alone) before
  accepting any claim: 07-explain-01.png confirmed Rod's bubble reads
  'That's the mistake Rasa's own engineers flag constantly. A' -- cut
  off mid-sentence with a stray trailing 'A', exactly as the review
  describes. 20-explain-13.png confirmed Rod's bubble reads
  'Skill-scoped memory. Public, which other skills can read. Private,
  for something only' -- also cut off mid-sentence; also confirmed the
  'LATER THAT AFTERNOON' time chip visibly overlaps Rod's own feet.
  22-realise-02.png confirmed Quackster's bubble reads 'Facts that
  should travel travel. Facts that shouldn't' -- a garbled, duplicated-
  word artifact, genuinely wrong text, worse than mere truncation; also
  confirms a stale/meaningless time chip on a non-CTA interior frame.
  The episode cover (004-skill-tool-boundaries_cover.png) independently
  confirmed by this seat MINUTES BEFORE this review arrived (while
  reviewing rasa-episode-SOW-16's own closeout) to carry mirrored 'boЯ'
  text on Rod's sweater -- the same defect class RULING-341 already
  named for comic-slides, now confirmed on a second, independent product
  by this seat's own prior, unprompted finding, not merely asserted by
  this review. This corroboration (Master's own independent catch,
  made before reading this review, matching the review's own §D.1 claim
  exactly) is unusually strong provenance for an unattributed review's
  content. Fix conforms when: every hold frame's rendered text is
  verified equal to its source script text (mechanically, not sampled);
  zero bubbles clipped at frame edges or with tails inside head boxes on
  a fresh render of episode 004; the det(transform)>0 mirror assertion
  is live at the shared sticker-draw layer and 'Rod' reads correctly on
  both the episode cover and every interior frame; the info-prop system
  replaces floating chips with in-world surfaces, fail-closed on
  overflow; dt verify passes; a fresh full render + midpoints pass is
  independently re-verified by Master viewing the SAME three previously-
  broken frames (07, 20, 22) directly before this ruling is considered
  closed."
binds: [rasa-episode]
binds-class: stream
genre: ruling
---

# RULING-342 — Episode renderer: one shared bubble engine, the transcript gate, the info prop, and world density

## Provenance, and a strong corroboration

Fourth unattributed technical review this session. `org-2d` (confirmed ducktyper-lane
Sparring seat) was asked directly; no reply arrived before this seat's own independent
verification settled the question. Unlike the three prior instances, this one carries
an unusually strong corroboration: **this Master seat independently found and named
the mirrored "boЯ" cover-text defect on its OWN, minutes before this review arrived**,
while reviewing `rasa-episode-SOW-16`'s own closeout — before reading a single word of
this review's own §D.1 claim of the identical defect. That is not this seat trusting
the review's text; that is two independent observations converging on the same bug.
The review's other central claims (real, garbled, mid-sentence bubble truncation on
three separate frames) were then independently re-verified by direct inspection of the
actual rendered PNGs, and all three reproduced exactly as described.

## The three confirmed truncation/garble instances, quoted exactly as rendered

- `07-explain-01.png` — Rod: *"That's the mistake Rasa's own engineers flag
  constantly. A"* — cut mid-sentence, a stray trailing "A".
- `20-explain-13.png` — Rod: *"Skill-scoped memory. Public, which other skills can
  read. Private, for something only"* — cut mid-sentence.
- `22-realise-02.png` — Quackster: *"Facts that should travel travel. Facts that
  shouldn't"* — a garbled, duplicated-word artifact; genuinely wrong text, not merely
  cut short.

This is a text-integrity defect, not a layout one — the episode as rendered says
things the script did not write. It outranks every visual finding in this ruling,
per the review's own §E ordering, which this ruling adopts unchanged.

## A. One bubble engine — adopted

**`@sa/comic-primitives/bubble` becomes the only bubble producer in the org.** The
episode renderer must import the same `bakeBubble`, the same hard constraints (H13/
H13b/H18, already landed and tightened for comic-slides this session via RULING-338/
341), the same measured-`FontMetrics` wrap — not a separate, older implementation.
Grep-assert: no bubble geometry or text-wrapping code remains in the episode package
after this lands. The solver runs per utterance, per beat segment, with that segment's
character positions and the shot's occupancy (info prop below, chips) as reservations,
cached on the beat's content hash.

**The splitter never truncates — it splits.** When narration text exceeds the
archetype's maxLines, the pipeline emits N sequential bubbles at sentence boundaries
(the split rule already specified for comic-slides). Truncation is deleted as a code
path entirely, the same way caption truncation was already deleted this session.

**The transcript-equality gate**, the assertion that makes this whole class
unrepresentable going forward: for every utterance, the text visible at the
utterance's hold frame must equal the script text, verbatim. One automated check over
rendered keyframes — render the hold frame, compare the baked text layer's own source
string (the renderer knows what it drew; no OCR needed). This one gate would have
caught all three confirmed instances above before this episode ever reached an
operator's eyes.

**Reveal rules:** typewriter reveal steps at word granularity (never mid-word); the
caret is an overlay that exists only during reveal and is asserted absent at hold and
at shot boundaries (fixes the caret-baked-into-a-hold-frame defect on `01-hook-01`);
reveal timing quantizes to the beat grid (`grid.json`, already exists for chiptune —
reused, not reinvented).

## B. In-world information display — the info prop, adopted

Floating orange UI chips ("Local Tools, Global Tools", "Sound familiar?", the URL
card) currently do the two-systems tell as UI pasted over the world. `01-hook-01`'s
own world already contains a blank signboard on the back wall — an empty slot built
for exactly this content. Ruled: an `InfoProp` (zeppelin-banner / wall-board /
flap-board / conveyor-ticker per world set), lane `'far'`, a measured `TextSurface`
contract that is FAIL-CLOSED (a string that doesn't fit is a build error, never
overflow), content driven by the same beat markers the HUD already consumes. One info
surface per shot, occupying a real solver reservation so bubbles can never collide
with it. Start with the wall board (zero new art, already drawn in-frame); land the
zeppelin variant second. This also fixes the CTA-URL overflow (§D below) by
construction, since the surface itself is fail-closed.

## C. World density — dressSlide/laneTint reuse + a 9:16 band plan

Two causes, both real: mechanically, the episode world-dresser is not the slides'
`dressSlide` — density is low, `laneTint` is still the confirmed-wrong opacity-wash
(the THIRD product this session found shipping that exact defect), and props are cut
mid-object at frame edges. Ruled: episodes consume `dressSlide` + `laneTint` (already
fixed for comic-slides via RULING-338/341, reused not reinvented) + the fully-in-or-
out prop rule, with density-per-shot-type as descriptor data. Compositionally: a 9:16
frame gets a real per-band plan — upper band = info prop + hanging/ceiling props, mid
band = wall content, floor band = characters + furniture as now, plus the same
vertical-balance cost term named in the comic-slides amendment. `12-aside-quackster-
01`'s dreamy depth-of-field treatment is genuinely good and is kept as a named mode,
not swept into the density fix.

## D. The cover and cross-cutting findings

1. **Mirror fix at the shared layer, not per-product.** The episode cover carries
   `boЯ` on Rod's sweater — the SAME defect RULING-341 already named for comic-slides,
   now confirmed on a second product by this seat's own independent catch. Proves the
   flip lives in a shared sticker-draw layer. Ruled: the sticker draw call itself
   asserts `det(transform) > 0` unless `variant.mirrorable === true` — one assertion,
   the lowest shared layer, both products covered by construction. Reuses the
   `mirrorable` tagging work RULING-338 already shipped for comic-slides — no new
   tagging pass needed, only the shared assertion site.
2. **One style class per cover, extended from the slides rule.** Three style classes
   (flat Rod, painterly Mator, heavy-ink Quackster) appear side by side on one cover.
   The comic-slides one-styleClass-per-carousel rule extends to episode covers,
   asserted at candidate time.
3. **The cover template is good — absorbed into `ChromeSpec`, not treated as an
   exception.** Serif display title, red wedge, trio lineup — kept as the
   episode-cover profile within the same shared chrome system (same tokens, same
   badge family, spine-compatible per RULING-341's masthead work), not a fourth
   separate chrome system.
4. **Chips need occupancy like every other chrome element.** The CTA URL chip
   overflows its own plate (confirmed independently by this seat on `24-cta-02.png`
   minutes before this review arrived — "agent-" bleeding off frame); the time chip
   sits on Rod's own feet on `20-explain-13`; a scene-time chip appears on
   `22-realise-02`, an interior frame where it carries no real narrative function.
   Ruled: chips are chrome — measured, fail-closed, in the occupancy model. The
   time-chip device itself ("MONDAY, 9:14 AM") is a good storytelling beat and is
   kept, governed rather than removed.
5. **Per-beat expression wiring.** `20-explain-13` shows Rod alarmed while delivering
   a neutral teaching line — the comic-slides tag-driven expression selection isn't
   consulted per beat in the episode path. Ruled: wire the same per-beat lookup
   against the same content files.

## Dispatch order (per the review's own §E, adopted verbatim)

1. The splitter-splits + transcript-equality gate — wrong words on screen outrank
   everything visual.
2. The `det(transform)>0` mirror assertion at the shared sticker layer — one
   assertion, both products, brand-integrity-critical.
3. The shared bubble engine (per-beat solve) + chip occupancy.
4. The wall-board info prop (zero new art); the zeppelin variant second.
5. World density: `dressSlide`/`laneTint` reuse + the per-band plan + balance cost.
6. Cover style-class assertion; cover template absorbed into `ChromeSpec`.

## Acceptance on the next episode render

Every hold frame passes transcript equality; zero carets outside reveal windows; zero
bubbles touching frame edges; zero tail pixels inside any head box; `boЯ` impossible
(det assertion green, the cover in the fixture set); one style class per cover and per
episode; the info surface present in every interior shot, transitioning on downbeats,
zero overflow by construction; no prop cut mid-object; no chip over a character; the
CTA end-card carrying the URL on the info surface, legible at feed scale.

## What this does not do

Does not block the already-in-flight `rasa-episode` stream's CTA-URL content fix from
landing once this ruling's own text-integrity fix is also in place — but this ruling
DOES mean episode 004 as currently rendered (with the confirmed truncation/garble
defects) is NOT accepted for merge as-is, regardless of the CTA fix. A fresh re-render
against the fixed renderer is required before this episode is considered done.

## Channel audit

Provenance checked (asked the confirmed ducktyper Sparring seat, busy/no reply before
this seat's own verification completed). The review's most serious claims are
independently reproduced by direct inspection of the actual rendered files, with one
claim (the mirror defect) independently discovered by this seat BEFORE reading the
review at all — an unusually strong corroboration, named plainly as such.

— DUCKTYPER Master (AGENT, RULING-206), 2026-08-21
