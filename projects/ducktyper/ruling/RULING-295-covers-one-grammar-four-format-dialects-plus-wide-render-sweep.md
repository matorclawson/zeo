---
ruling: "295"
title: "Slots are not the cause of boring covers -- cheaply-filled varying slots are. Extends
  RULING-294's single episodeCover slot system into one grammar with four format dialects
  (animated episodes, HUD social shorts, comic sliders, long-form 16:9 YouTube), fixes what
  is genuinely fixed (chrome/palette/type/face-rule) vs. what must vary per format (slot
  geometry, subject meaning, expression, curiosity mark, title voice), and charters a wide
  render sweep across fixtures/episodes as the actual validation gate the operator will
  judge by eye before any further downstream work (3-repo split, profrodai outro/chrome,
  full episode re-render) proceeds"
authority: operator
scope: "project:ducktyper"
status: SUPERSEDED
superseded_by: "297"
supersedes:
requested_by: "operator, live in-session (2026-08-18), relaying a third design-literate
  review directly challenging RULING-294's own framing ('why do slots reduce boredom') and
  giving the concrete counter-argument (Kurzgesagt/MrBeast/Veritasium/3Blue1Brown/newspaper
  front pages all run rigid slot grids and are not boring -- recognisability IS the fixed
  part; sameness comes from a shallow subject library filling the varying slots cheaply, not
  from having slots at all), plus explicit format-specific guidance for HUD shorts, comic
  sliders, and long-form YouTube RULING-294 never addressed (episodeCover-only scope);
  operator's own instruction: 'render new covers... existing ones all look more or less the
  same or just plainly bad' -- a real render sweep, not just a schema extension, is
  demanded, with operator eye-verdict as the actual gate before the 3-repo split or
  profrodai outro/chrome work proceeds (RULING-291 s3 sequencing hold)"
created: 2026-08-18
updated: 2026-08-18
landing_commit: self
binds: [covers]
binds-class: role
conformance: "covers' next SOW(s) ship: (a) a corrected mental model recorded in code
  comments/docs at the point of slot definition -- slots are not the risk, a subject
  library that is never really authored (placeholder-shaped subjects that still render as
  'complete') is; RULING-294's own restaufwand item 5 (same atom-ring subject for every
  episode) is now explicitly named as THE live instance of this exact risk, not a cosmetic
  gap; (b) the fixed/varies split re-stated precisely per s2 below and enforced structurally
  where practical (a lint/test that fails if 'fixed' properties -- chrome content shape,
  palette token source, type family, the face-crop rule -- diverge across format dialects
  without a named reason); (c) at minimum a real design pass (not necessarily a full build)
  for the 3 non-episodeCover formats named in s3 -- HUD social shorts, comic sliders,
  long-form 16:9 -- identifying what already exists in each pipeline vs. what is net-new,
  since RULING-294 only ever touched episodeCover; (d) a genuinely wide render sweep (the
  operator's own explicit ask: 'render new covers... existing ones all look the same or
  bad') covering enough real fixtures/episodes across formats that an operator eye-verdict
  at s5's acceptance bar is actually possible, not just one more single-fixture proof; (e)
  this is the gate RULING-291 s3 names -- no 3-repo-split content-migration commits and no
  profrodai outro/chrome build work lands until the operator has reviewed this sweep's real
  output and confirmed it clears the bar"
genre: ruling
---

# RULING-295 — one grammar, four dialects; the subject library is the real risk, not the slots

> **SUPERSEDED by RULING-297** (2026-08-18, same day). This ruling correctly identified
> that a cheaply-filled subject slot (not the slot mechanism itself) was the real risk —
> and named `covers-SOW-10`'s own reused atom-ring device as the live instance. RULING-297
> agrees with that diagnosis and goes one step further: it retires the subject-DEVICE-
> library approach entirely (§1's own 12-device `subjectLibrary.ts`, built against this
> ruling's own charter) in favor of real staged scenes rendered through the same pipeline
> episodes use, plus a feed-distance gate that makes reuse a build error rather than a risk
> to watch for. This ruling's format-grammar mapping (episodeCover/HUD-shorts/comic-sliders/
> long-form) and its finding that `videoCover` is real prior art both remain useful context
> for RULING-297's own dispatch. Kept on disk per this corpus's own supersede-don't-delete
> discipline.

## 0 — the correction to RULING-294's own framing

RULING-294 (and my own restatement of it) implicitly framed a fixed slot geometry as the
thing standing between the old flat covers and better ones. That framing is wrong, and a
third design-literate review the operator relayed makes the correct argument precisely:
**slots don't cause boredom; cheaply-filled varying slots do.**

The concrete counter-evidence is real and checkable: Kurzgesagt, MrBeast, Veritasium,
3Blue1Brown, and every major newspaper front page all run genuinely rigid slot grids —
fixed type, fixed palette, fixed logo/chrome position — and none of them read as boring or
templated. **Recognisability IS the fixed part.** What varies in every one of those
examples is the *subject* — a fresh illustration, a specific real visual idea, a real
reaction — and that variation is expensive to produce, not decorative. RULING-294 §2's own
rule ("uniqueness must come from subject, not randomized decoration") already pointed at
this correctly; this ruling sharpens the reason WHY: a slot with a cheap or repeated subject
in it still renders as a "complete-looking" cover, which is precisely what makes cheap
subjects tempting once a slot system exists. **The grid is not the threat. The empty grid
that looks finished is.**

This is the same law this repo already applies to the render engine itself: sameness is
what determinism-done-thin looks like, and the fix is always depth on the decision side,
never less structure. Applied to covers: RULING-294's own shipped `covers-SOW-10` restaufwand
item 5 ("subject's atom-ring device is the same for every episode in this build") is not a
cosmetic gap to fill whenever convenient — **it is the live, current instance of exactly
this risk**, and must be named and treated as such by whoever picks up subject-library
authoring next, not quietly left as a placeholder that happens to render cleanly.

## 1 — the fixed/varies split, corrected and precise

RULING-294 §2's table already separated "fixed" (`chrome`) from "varies" (`title`/
`subject`/`face`-expression), but did not define "fixed" narrowly enough. Restated:

**Genuinely fixed, across ALL formats (this is the property/house signal):**
- Chrome content shape (category label + file № + wedge device) — not its exact pixel
  position (that's geometry, which is format-specific per §3), but that a cover HAS this
  device and it reads as the same family across a feed.
- Palette token source (the brand descriptor's palette, not per-cover invention).
- Type family (the brand's display/mono faces, per the existing `@sa/brand`/
  `brand-descriptor` tokens).
- The face rule itself — that a face slot exists and follows the bust-crop discipline
  RULING-294 §3 already specifies — even though the format-specific SIZE of that slot
  varies enormously (§3 below).

**Must vary, and varying it is not the problem, cheap variation is:**
- Slot geometry (already format-specific per RULING-294 §2.1-2.3; §3 below adds the other
  three formats).
- `subject`'s actual content — this is the uniqueness mechanism and it is illustration
  work, not a config toggle. A subject library that is genuinely authored per-episode/
  per-video is required; a single reused device (the current atom-ring) is a placeholder,
  not a shipped feature, however clean the render looks.
- `face`'s expression (RULING-294 §3's five-expression set, still real, later work).
- The curiosity mark (RULING-294 §3.5), if present.
- Title voice/content (the actual words, not the geometry that holds them).

**The concrete test for whether something belongs in "fixed":** would changing it make two
covers from the SAME format/property look like they're from different shows? If yes, it's
fixed. Everything else is supposed to vary, and RULING-294's own conformance already
requires that the variation be real (a nameable subject object) rather than decorative
(randomized color/particle noise) — this ruling does not change that rule, it explains why
it exists.

**If twenty covers in one format end up with the eye landing in the same spot every time**,
that is the signal to add a second layout variant for that format (a real design fork,
still inside the fixed chrome/palette/type), not a signal to abandon slots.

## 2 — one grammar, four dialects (the real scope gap)

RULING-294 only ever specified `episodeCover` — one of at least four real cover surfaces
this repo renders or will render. Treating episodeCover's spec as the whole answer was a
real scope error, now corrected. **All four formats share the fixed properties from §1**
(same house, recognisable as one channel across a feed) **and diverge in slot geometry and
what the varying slots actually mean:**

**Animated episodes (`episodeCover`, RULING-294's existing scope).** Unchanged by this
ruling — face + subject object, per RULING-294 §§2-3, now amended per §1's corrected
fixed/varies framing above.

**HUD social shorts.** Real, distinct surface: the thumbnail is frequently the video's own
first frame, not a standalone designed image — it functions as a "stopping frame," not a
cover. Consequences: larger text than episodeCover's own ceiling may be appropriate (verify
against the actual HUD render pipeline, do not just reuse RULING-294 §3's 5-word/28-char
number without checking it fits this format's real viewing pattern); the subject can be
MOTION-IMPLIED (a frame composed to look like it's mid-action, not a static illustration);
the `badgeReserve`-equivalent exclusion corner differs by platform and must be re-derived
per platform, not assumed identical to episodeCover's. This is very likely the format where
`face` matters least and the text-hook matters most — a real design pass should confirm or
refute this, not assume it.

**Comic sliders.** A genuinely different object: the cover is not a standalone image, it is
slide one of a swipe sequence, and its job is to promise the swipe, not to summarize the
content. The right pattern is a partial reveal (a panel visibly cut off at the frame edge,
a speech bubble with its payoff hidden) — slots still hold (chrome/title/subject/face all
still apply) but `subject`'s MEANING changes: it is not "the episode's idea rendered as an
object," it is "a fragment of the episode's idea, visibly incomplete."

**Long-form YouTube (16:9).** The format RULING-294 §2.2 explicitly filed as out-of-scope
and preserved as unused reference geometry — this ruling confirms that scoping was correct
(episodeCover genuinely has no 16:9 aspect) but requires this format be built, not
deferred indefinitely: it is the biggest, most CTR-competitive surface this repo will ever
render to, and the one format where CTR is actually measurable after publish. Concretely:
`face` should be MUCH larger here than in any other format — top performers in this
category run a face at 40-50% of frame, well past episodeCover's own ~30%-of-9:16-height
figure, and RULING-294's 9:16/1:1/4:5 numbers should not be assumed to generalize. **This is
also the format where A/B variant generation belongs** — long-form is where real CTR data
can actually be collected post-publish, and a slot system is exactly what makes generating
2-3 real variants of one cover cheap (same subject/face/title, different geometry emphasis
or crop) rather than expensive. RULING-294 never specified this; it is real, in-scope,
later work, not a rejection of anything already built.

## 3 — the render sweep is the actual gate, not a schema change

The operator's own words: "render new covers... existing ones all look more or less the
same or just plainly bad." This is a demand for real, viewable output at scale, not a
demand for more specification. `covers-SOW-10` proved the mechanism works on ONE fixture;
that was correct and sufficient for ITS OWN narrow scope (RULING-294 §5 steps 1-2), but it
is not what closes this ruling. **A genuinely wide render sweep — enough real
fixtures/episodes, across as many of the four formats as are buildable now, for the
operator to form a real eye-verdict at scale — is required before any of the following
proceed** (per RULING-291 §3's sequencing hold, which this ruling is the gate for):

- The physical 3-repo split (RULING-291).
- profrodai's dedicated outro animations and chrome (separately real, separately
  chartered, held behind this same gate per RULING-291 §3).
- Any full episode re-render sweep (the operator's own stated order: covers judged first,
  THEN episodes re-render).

This is not a new rule; it is RULING-294 §7's acceptance criterion #9 (an 8-episode feed
mock) generalized to the real ask — and widened, since the operator's complaint spans
format, not just one design's repetition within episodeCover.

## 4 — what this does NOT do

Does not revoke or weaken RULING-294's own slot geometry, hard-typed title contract,
badgeReserve exclusion mechanism, or sequencing discipline (composition before texture) —
all of that stands, corrected only where §1 sharpens the reasoning and §2 extends scope to
new formats. Does not mandate building all four formats' full designs in one stream — §2's
"at minimum a real design pass" language explicitly allows scoping the actual BUILD work
across multiple SOWs, same discipline RULING-294 already used. Does not authorize starting
the 3-repo split or profrodai outro/chrome work — RULING-291 §3's hold remains binding until
this ruling's own render-sweep gate (§3 above) is cleared by a real operator eye-verdict.

## CHANNEL AUDIT

The operator's relayed review is reproduced in substance throughout §§0-2, not paraphrased
into vagueness — the Kurzgesagt/MrBeast/etc. counter-example, the "empty grid that looks
finished" framing, and the per-format guidance for HUD shorts/comic sliders/long-form are
all preserved. `covers-SOW-10`'s own restaufwand item 5 is cited by its own filed text, not
reconstructed from memory. The claim that long-form face sizing "should not be assumed to
generalize" from RULING-294's own numbers is flagged as a design hypothesis from the
relayed review, not yet independently render-verified — §3's sweep is exactly where that
gets tested against real output, not assumed true by this ruling's own authority.
