---
ruling: "349"
title: "HUD shorts: three findings, ranked. (0) A SECOND, independently
  confirmed off-registry-character incident -- the exact asset
  (profrod-act-in-conversation.svg) that RULING-343's own priority-zero
  fix chose as the safe replacement for act-engaged depicts Rod
  interviewing an unregistered woman; confirmed directly by Master on
  the real shipped 2026-08-21_9x16_social.mp4 (frames ~10s/~18s) after
  independent convergent traces from two dispatched agents using
  different methods. Root mechanism: the asset's dialogue is outlined
  SVG glyph geometry, not <text> nodes, so no string-grep gate could
  ever have caught it -- this needs eyes on rendered bytes, not lint.
  (1) A real cross-surface cover CONTRACT, chartered directly (Sparring
  cosigned clean): every artifact surface gets a materialize stage that
  produces a cover, prepended-never-replaced by construction, asserted
  by a byte-identity probe-frame gate. (2) NOT a wholesale adoption of a
  third-party 'remotion-video skill' -- confirmed independently that no
  such skill exists anywhere in this repo or environment, and the
  operator directly corrected the framing mid-session: extract the
  review's concrete techniques (7-primitive motion vocabulary, VO-
  driven kinetic typography, screens-as-scenes, PiP character geometry,
  computable-checklist-as-gates) and fold them into RULING-343's own
  ALREADY-ACTIVE content-engine rebuild (items 1/2/3/5) as its
  implementation vocabulary -- this is filed as an AMENDMENT to
  RULING-343, not a parallel ruling, per Sparring's own binding
  condition, with a one-short pilot required before the motion
  vocabulary constraint binds fleet-wide."
authority: master
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "operator, 2026-08-21: relayed a technical review titled
  'the cover contract, and the HUD becomes a video' proposing a cross-
  surface cover contract and adoption of a 'remotion-video' skill as
  HUD production grammar, plus re-escalating an off-registry-asset
  finding as a second recurrence. Binds on operator authority per
  SPARRING-HANDOFF-2026-08-21 s3.4 -- no provenance query owed --
  frame-verification mandatory and performed (a dispatched stream,
  independently corroborated by a second dispatched agent using a
  different method, both independently re-confirmed by this seat
  directly on the real shipped MP4 before ruling). Sparring (org-2d)
  separately engaged for architectural read; filed SPARRING-REVIEW-
  PULP-COVER-HUD-SKILL-DIRECTOR-2026-08-21, splitting the HUD proposal
  (cover contract cosigned clean; skill-adoption conditioned on a pilot
  and on landing as a RULING-343 amendment, both adopted below).
  MID-SESSION OPERATOR CORRECTION, live: 'we do not need a remotion
  skill! What we need is to take the learnings of that skill and use it
  to improve our hud' -- this ruling is written to that correction, not
  to the review's own 'adopt the skill' framing, and independently
  confirms the correction was necessary: no remotion-video skill exists
  anywhere in this environment to adopt in the first place."
created: 2026-08-21
updated: 2026-08-21
landing_commit: self
folds_into: projects/ducktyper/sow/rasa-hud/
conformance: "Item 0 (incident) conforms when: profrod-act-in-
  conversation.svg's off-registry content is fixed at the operator's
  direction (remove/replace/re-author, same bar as RULING-343's own
  act-engaged fix); the three-hypothesis ingress trace below is run and
  its answer determines the durable fix, not assumed; a rendered-
  contact-sheet eyes review (not a lint rule -- confirmed structurally
  incapable of catching this class) covers the FULL registry (~109
  assets: 78 profrod + 27 mator + 4 quackster, canonical counts per
  rasa-hud SOW-3), not defaults-only -- raised from the original
  defaults-only floor per Sparring's reception caveat
  (SPARRING-RECEPTION-RULINGS-348-349-350-2026-08-21 s2): the class has
  now paid out twice in one week against a defaults-only floor, the
  marginal cost of one contact sheet + one viewing session over the
  narrower version is minutes, and any registered asset is one explicit
  tag away from becoming reachable, not just defaults. Item 1 (cover
  contract) conforms when: 07-cover lands as a real materialize stage
  for all three surfaces; the cover-displaced-body probe-frame gate
  (byte-identity on k in {0,mid,last}) is live and its exclusion list is
  explicit and reviewed, never grown by convenience; artifact-has-cover
  fires on any publish manifest missing a cover asset; a fresh HUD
  render's thumbnail.png is byte-identical to the cover's own hold
  frame. Item 2 (vocabulary amendment to RULING-343) conforms when: the
  computable checklist items land as real build assertions; ONE short
  is rebuilt under the full vocabulary (primitives-only, VO-driven,
  screens-as-scenes, PiP slot) with new gates on and an operator-eyes
  verdict recorded BEFORE the primitives-only constraint is asserted
  fleet-wide; the footer handle row no longer clips at either edge,
  confirmed on real extracted frames."
binds: [rasa-hud]
binds-class: stream
genre: ruling
---

# RULING-349 — HUD shorts: a second incident, the cover contract, and the content-engine vocabulary (amends RULING-343)

## Provenance, and why this ruling is not what the relayed review asked for

The relayed review proposed HUD "adopt the `remotion-video` skill... as its production
grammar." **Independently confirmed by this seat: no such skill exists anywhere in this
repo or reachable environment** (searched the full repo tree and `.claude/skills/`
equivalents — zero hits). The operator corrected the framing directly, mid-session: *"we
do not need a remotion skill! What we need is to take the learnings of that skill and use
it to improve our hud."* This ruling is written to that correction. What follows is not an
adoption of an external artifact — it is an extraction of specific, concrete techniques
the review names (a bounded motion-primitive vocabulary, VO-synced kinetic typography,
scene structure with retirement, PiP character geometry, computable pre-render checks)
folded into machinery this product already owns or that RULING-343 already charters.

## 0 — A second off-registry-character incident, confirmed independently, twice over

**This is the highest-priority finding in this ruling and lands ahead of everything
else**, per the same same-day-incident discipline RULING-343 itself established.

Two independently dispatched verification agents, using different methods (one tracing
the render call path, one corroborating via a separate rasterization/code-search
approach), converged on the identical root cause: `packages/assets/src/assets/profrod/
profrod-act-in-conversation.svg` — the asset RULING-343's own priority-zero fix
(`ducktyper@89d1fd85`) chose as the new default-fallback replacement for the retired
`act-engaged` — depicts **Rod interviewing a second, unregistered woman character**, not
a single-character "attentive" pose as its own registry comment claimed.

**This seat independently re-confirmed the claim directly, a third time, on the real
shipped artifact** — not the review's prose, not the streams' reports alone: extracted
frames via `ffmpeg` from `/Users/rodbot/Documents/SA_Media/renders/hud/2026-08-21/
2026-08-21_9x16_social.mp4` and viewed them directly. Frames at approximately 10s and 18s
show a two-panel comic: Rod says "So, tell me about your project!"; an unregistered woman
responds "It's all about automating data analysis!" `git blame` on the fallback line
(`packages/hud-sm-shorts/src/brand/bylineExpressions.ts:59-60`) confirms this exact
mapping was authored at `89d1fd85` — RULING-343's own incident fix. **The fix that retired
one brand-safety defect installed a second one in the same commit, because the replacement
asset was selected by its registry comment ("an existing single-character wired pose"),
never by rendering and looking at it.**

**A structural finding that changes how the durable fix must work:** one of the two
verification agents found that this SVG's dialogue text is baked as outlined `<path>`
glyph geometry, not `<text>`/`<tspan>` nodes — which is why a repo-wide grep for the
visible dialogue strings returns zero matches despite the content being real and on
screen. **Any future gate built as a text/string check over SVG source structurally
cannot catch this defect class.** It requires rasterization and a real visual review, not
a lint rule — named here precisely so the fix isn't mis-scoped as a grep extension.

**Provenance of the bad asset itself:** traced to `ducktyper@dedd4810` ("add profrod act
and face pose variants and strip C2PA manifest from profrod svgs") — a batch pose-add
commit, not a targeted, individually-reviewed addition. This is how a two-character scene
ended up filed under a name implying single-character content.

### A correction to the review's own framing, per Sparring, independently confirmed

The review calls this "evidence the dispatch isn't executing" — **this is only half
right, and the half that's wrong changes the fix.** Independently confirmed (this seat ran
`git merge-base --is-ancestor aea7b14c origin/main` directly): the closed-catalog
content-lint gate from RULING-343's own §incident item 3 (`Z031`–`Z034`,
`ducktyper@aea7b14c`) **is merged** — `origin/main` HEAD is itself the RULING-343 P1+P2
merge commit. The dispatch executed. **Ruled: no finding in this ruling may assert the
gate is unlanded — it is landed, and it structurally cannot catch this defect class
(content-lint validates that a reference resolves to a registry entry, never what that
entry's art depicts).**

**Ruled — the fix routes on a three-hypothesis ingress trace, adopted from Sparring's
cosign, not pre-decided here:**

- **(a) Stale render:** the flagged frame predates a fix already merged elsewhere → a
  re-render is the whole fix, no new mechanism needed.
- **(b) Path-guess ingress:** an image reaching a render outside any registry entirely →
  this is RULING-343's own still-unimplemented fix item 3 (a render-PATH
  unregistered-asset gate — every raster/SVG resolves through a registry by id at render
  time, distinct from the content-lint half that already shipped). If the trace lands
  here, THIS is the precisely-named unexecuted dispatch.
- **(c) A registered asset whose art depicts off-cast/inappropriate content** — this
  incident's own actual shape, confirmed above. The honest limit of everything landed so
  far: the content-lint sweep verified references resolve to the registry, never what each
  registered asset's art depicts. **If (c), which this seat's own direct frame inspection
  confirms it is, the fix nobody has yet chartered is a one-time catalog ART review** —
  eyes over every registered asset's actual depicted content, defaults/fallbacks reviewed
  first — plus a promotion gate for any new registry entry (render it, look at it, before
  it can become reachable, let alone a default).

**Ruled, the specific fix:** (1) `profrod-act-in-conversation.svg`'s content is
fixed — removed, replaced, or re-authored to genuinely single-character content — per the
operator's own direct instruction and the same bar RULING-343 already set for
`act-engaged`. (2) The ingress trace above is run for real, not assumed to be (c) just
because this instance confirms it — a fallback-selection process fix (never choose a
default/fallback asset by registry comment; render and view it first) is charged
regardless of which hypothesis the trace lands on, since the mechanism that produced BOTH
incidents was the same: an unreviewed default-fallback selection.

## 1 — The cover contract, chartered directly (Sparring: co-signed clean)

**Ruled, adopted directly, no pilot condition** — Sparring's own read: a materialize
stage (`07-cover`, content-hash cached like every other stage) producing a cover for every
artifact surface, wired so it cannot displace content, is "precisely this corpus's
IR-identity v2 instrument shape" — mechanical, additive, independently falsifiable.

```
Surface          Cover format         Wiring                          Profile
Comic carousel    1:1 pulp cover       S0 (per RULING-348); slides     pulp-1x1
                  (RULING-348)         renumber automatically
HUD short         9:16 hook cover      Prepended sequence (below) +    hook-9x16
                  (below)              thumbnail.png = cover hold frame
Animated episode  9:16 episode cover   Poster/thumbnail in publish     episode-9x16
                  (existing product)   manifest; video opens on hook
```

**Prepend, never replace — the mechanical form, adopted verbatim:**

```tsx
<Composition id="hud-with-cover" durationInFrames={COVER_DUR + BODY_DUR}>
  <Sequence durationInFrames={COVER_DUR}><CoverScene /></Sequence>
  <Sequence from={COVER_DUR}><Main /></Sequence>  {/* Main's TIMING untouched */}
</Composition>
```

The invariant is asserted, not trusted: the `cover-displaced-body` gate renders three
probe frames of the body composition alone (`k ∈ {0, mid, last}`) and the combined
composition at `COVER_DUR + k`, and requires byte-identity. **Ruled, one line Sparring
named as worth keeping explicit:** the exclusion list for the probe-frame comparison (if
any pixel-level nondeterminism requires one) is explicit, reviewed, and never grown by
convenience. `artifact-has-cover` fires on any publish manifest missing a cover asset.
Both gates run in CI.

**The HUD cover is a hook cover:** resolves the apparent tension between "no brand-card
open in the first 60 frames" (a real, adopted pacing law, §2 below) and "cover is
prepended" — the cover payload IS the hook question over the problem-beat scene, brand
mark small in a corner chip (trade dress per RULING-348 §1, not a full lockup — the lockup
stays at the CTA). Duration 30–45 frames. The exported `thumbnail.png` is this cover's own
hold frame — feed-thumbnail and cold-open become the same designed object, not two.

## 2 — The content-engine vocabulary: an AMENDMENT to RULING-343, not a parallel ruling

**Per Sparring's binding condition, adopted without modification:** RULING-343 already
rules the HUD content-engine rebuild (narration-as-clock, Screen/retirement, the demo
layer, the occupancy solver, the character stage slot — items 1/2/3/5, still substantially
unbuilt per the session handover). The review's proposed vocabulary describes the SAME
rebuild in a second vocabulary. **Two ACTIVE rulings describing one rebuild differently is
the re-litigation trap doctrine warns against** — a future stream obeys whichever it read
last. This section therefore amends RULING-343 directly; it does not stand alone.

**RULING-343 §1–§5 are extended with the following as their IMPLEMENTATION VOCABULARY**
(techniques extracted from the review, per the operator's own correction — not an external
skill dependency, since none exists to depend on):

- **A bounded motion-primitive set** (the review's own 7-primitive table) becomes the
  vocabulary RULING-343's narration-clock and screen-retirement work is built FROM. Every
  animation call in HUD scene code is wrapped in a named primitive helper — a bare,
  unwrapped interpolation call in a scene file fails a new `one-off-motion` assertion.
- **VO-driven kinetic typography**, attached to RULING-343 §1's own narration-as-clock
  requirement: word-level timestamps (the review names Whisper; the mechanism is
  build-stream's choice, the CONTRACT is word-start-frame sync, never an estimate) drive
  phrase-reveal typography, quantized to the existing beat grid.
- **Screens-as-scenes**, mapped onto RULING-343 §2's already-ruled `Screen`
  unit/retirement/ink-budget — "one implementation, two documents agreeing," per the
  review's own accurate framing, adopted.
- **The PiP character-slot geometry**, replacing the "random and weird" placement
  RULING-343 §4 already named as deleted — a fixed slot, not a paste, per-section
  expression from the existing tag files.
- **Computable checklist items become real build assertions**, not review notes:
  type-minimum, word-density ceiling, primitive-only, one-mid-animation,
  clipped-containers, scene-duration, safe-area (extending RULING-343 §4's own solver),
  no-brand-open (governs the FIRST 60 frames of the BODY composition, post-cover — the
  cover itself is exempt by design, since it IS the intentional hook per §1 above).
  Perceptual items (micro-moments budget, overall motion feel) remain an eyes review, not
  a gate — named honestly as such, not pretended computable.

**Binding pilot condition, adopted from Sparring, unmodified:** "the 7-primitive table
becomes the ONLY animation vocabulary" is a constraint on every future render and a
rewrite of present ones — the same big-bang shape as the storage migration Sparring
already gated with blocking conditions. **ONE short is rebuilt under the full vocabulary
(primitives-only, VO-driven, screens-as-scenes, PiP slot), new gates ON, with an
operator-eyes verdict on the render — before "ONLY" binds fleet-wide.** If the pilot reads
well, the constraint activates with a paid proof. If it doesn't, the cost is one short, not
the surface. The checklist-to-gate conversion itself (additive, independently falsifiable
per item) is NOT subject to this pilot condition and charters directly, per Sparring's own
split.

## 3 — Residuals confirmed this frame, independently re-verified by this seat

Safe area landed (title-clip fixed — credit, matches the session's own brand-flag+safe-area
merge). **The footer handle row still clips at both horizontal edges** — independently
re-confirmed by this seat directly on extracted frames from the current
`2026-08-21_9x16_social.mp4` (`@PROFRODAI` cut at the left edge, `@PROFR...` cut at the
right edge). Ruled: measured layout, ≤3 handles + domain, still owed, folded into this
dispatch. S9's end-card handle row (RULING-348 §5) is named as a real, working reference
implementation to reuse, not redesign from scratch.

## Dispatch order

0. **The incident fix (item 0 above)** — same-day, highest priority, ahead of everything
   below, per RULING-343's own established same-day-incident discipline.
1. The cover contract (§1) — charters directly, no pilot condition.
2. The checklist-to-gate conversion (§2, the non-piloted half) — charters directly.
3. The vocabulary pilot: one short, full grammar, new gates on, operator-eyes verdict
   (§2's binding condition) — before the primitives-only constraint binds fleet-wide.
4. VO wiring (RULING-343 §1, still owed) using the pilot's now-proven mechanism.
5. Screens/retirement (RULING-343 §2) + demo layer (RULING-343 §3) + character PiP slot
   (RULING-343 §4), per the pilot's proven vocabulary.
6. Footer handle-row fix (§3) rides along with whichever of the above touches chrome first.

## Acceptance

Item 0: no brand-inappropriate or off-registry asset reachable by any path including as a
default/fallback, confirmed by a rendered-eyes review (not a lint rule) of the FULL
registry (~109 assets, defaults/fallbacks reviewed first but not the review's only
scope — raised per Sparring's reception caveat, §0 above); the ingress trace's answer is named in the closing SOW,
not assumed. Item 1: three probe frames prove prepend-not-replace on a real re-render;
`thumbnail.png` byte-identical to the cover's hold frame; `artifact-has-cover` green on the
publish manifest. Item 2: the pilot short passes every computable checklist gate and
receives a recorded operator-eyes verdict before "primitives-only" is asserted on any
other short; VO present with word-synced reveals; the footer handle row clips at neither
edge on a fresh extracted frame.

## Channel audit

Frame-verified three times before this ruling landed: two independently dispatched
verification agents using different methods, both independently re-confirmed by this seat
directly on the real shipped MP4 (not the review's prose, not either stream's prose
alone). Sparring's architectural read is adopted where it applies (the cover contract, the
pilot condition, the RULING-343-amendment structure) and named precisely where it does.
The review's own "adopt the skill" framing is NOT adopted — independently confirmed no
such skill exists to adopt, and the operator corrected the framing directly mid-session;
this ruling is written to the correction. A real process failure is named plainly: the
RULING-343 incident fix that retired one brand-safety defect installed a second one in the
same commit, because the replacement was chosen by a registry comment, not by rendering
and looking at it.

— DUCKTYPER Master (AGENT, RULING-206), 2026-08-21
