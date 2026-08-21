---
ruling: "343"
title: "OPERATOR-CONFIRMED BRAND-SAFETY INCIDENT, ROOT-CAUSED: the HUD short
  for 975-rasa-local-global-tools shipped a two-panel comic depicting Rod
  proposing marriage to a character outside the cast. Root cause found,
  not just the symptom -- packages/hud-sm-shorts/src/brand/
  bylineExpressions.ts makes 'engaged' the DEFAULT fallback expression
  for any untagged content (line 15: 'if (!tags?.length) return
  \"engaged\"'), and packages/assets/src/assets/profrod/profrod-act-
  engaged.svg (a real, multiply-registered ProfRodRegistry.ts asset, not
  an unregistered/off-catalog file) depicts a marriage-proposal scene --
  a semantic collision between 'engaged' (attentive) and 'engaged'
  (betrothed) that silently promoted an inappropriate asset to the
  universal untagged default. Operator confirmed directly: 'that
  rendering is real, it was a mistake to add it, we should remove it.'
  SEPARATELY, adopts the operator's own broader HUD-shorts diagnosis:
  the product is a timeline being rendered as a page (reveals only add,
  nothing retires, no narration means no pacing authority) -- rules
  narration-as-clock (VO required, forced alignment drives block
  entrance/exit), a real Screen unit with retirement and a 12% ink
  budget, a demo layer (file-tree/terminal/chat/diagram) as the visual
  anchor replacing prose, and the same occupancy/safe-area solver
  already shipped for comic-slides (RULING-338/341) extended to HUD
  chrome and a reserved character stage slot."
authority: master
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "operator, 2026-08-21: relayed a fifth detailed technical
  review this session on HUD shorts, opening with a real brand-safety
  finding. Master independently confirmed the finding by extracting
  real frames from the actual rendered MP4 (ffmpeg, not assumed) before
  the operator's own message arrived confirming it directly: 'that
  rendering is real, it was a mistake to add it, we should remove it,
  more important is everything else that sparring said.' This ruling
  therefore rests on operator confirmation for the incident itself
  (the strongest possible provenance -- not a peer review claim, the
  actual person who can authoritatively say 'this was a mistake')
  plus this seat's own independent root-cause trace (the bylineExpressions.ts
  default-fallback mechanism, found by direct grep/read, not asserted
  from the review's own text) for WHY it happened, which the review's
  own 'unregistered-asset' framing did not precisely name (the asset IS
  registered; the defect is a semantic-naming collision promoting it to
  a silent default, a more specific and more fixable root cause)."
created: 2026-08-21
updated: 2026-08-21
landing_commit: self
folds_into: projects/ducktyper/sow/rasa-hud/
conformance: "Master independently extracted real frames from the actual
  rendered MP4 (ffmpeg -vf fps=1/2 against $SA_MEDIA_ROOT/renders/hud/
  2026-08-21/2026-08-21_9x16_social.mp4) and viewed them directly,
  confirming: the two-panel proposal comic embedded mid-content on at
  least two sampled frames; title ink cut mid-glyph at the top frame
  edge; the entire document visible on one screen with no retirement;
  the social-handle row running off the right edge. Independently traced
  the real asset: packages/assets/src/assets/profrod/profrod-act-
  engaged.svg decoded and viewed directly, confirming a two-character,
  two-speech-bubble composition consistent with the review's own claim.
  Traced the real selection mechanism (grep across packages/hud-sm-
  shorts, packages/assets/src/characters): the asset IS registered
  (ProfRodRegistry.ts:45,149,257; ProfRodTypes.ts:59), contradicting the
  review's own 'unregistered-asset'/'off-catalog' framing -- the real
  defect is bylineExpressions.ts:15's own fallback ('if (!tags?.length)
  return \"engaged\"'), a semantic collision between the expression-slot
  name 'engaged' (meant as attentive/interested, per the type's own
  sibling values alarmed/delighted/teach/puzzled) and the asset's own
  real depicted content (a marriage proposal). Fix conforms when: the
  engaged.svg asset (or its content) is removed/replaced per the
  operator's own direct instruction; the default-fallback mechanism no
  longer silently selects brand-inappropriate content for untagged
  input (a real content-appropriateness review gate on ANY asset that
  becomes a default/fallback, not just this one instance); a real
  unregistered-asset gate ALSO lands per the review's own §0 (a genuine,
  separate hardening even though it did not catch this specific
  instance, since this asset WAS registered); the narration-as-clock,
  Screen/retirement, demo-layer, and occupancy-solver work in §1-5 all
  land per the review's own dispatch order; dt verify passes; a fresh
  HUD re-render is independently re-verified by Master viewing real
  extracted frames before this ruling is considered closed."
binds: [rasa-hud]
binds-class: stream
genre: ruling
---

# RULING-343 — HUD shorts: a brand-safety incident, root-caused, and the content-engine rebuild

## The incident, operator-confirmed, root-caused

A two-panel comic depicting a Rod-like character proposing marriage to a character
outside the ducktyper cast shipped inside the local/global-tools HUD short. **The
operator has confirmed this directly: "that rendering is real, it was a mistake to add
it, we should remove it."** This is not in dispute.

**Root cause, found by this seat's own independent trace, sharper than the review's
own "unregistered-asset" framing:** the asset is NOT unregistered or off-catalog — it
is a real, multiply-referenced entry in `ProfRodRegistry.ts`
(`packages/assets/src/assets/profrod/profrod-act-engaged.svg`). The real defect is in
`packages/hud-sm-shorts/src/brand/bylineExpressions.ts` line 15: `if (!tags?.length)
return "engaged"` — **"engaged" is the silent, universal DEFAULT expression for any
content with no expression tags.** The asset's own filename/slot name ("engaged," a
sibling of `alarmed`/`delighted`/`teach`/`puzzled` — clearly meant as *attentive,
interested*) collided semantically with what the actual art depicts (*engaged*, as in
betrothed). Any untagged HUD content silently promotes this asset to on-screen — which
is precisely what happened here.

**Ruled — the specific fix:**
1. Remove or replace `profrod-act-engaged.svg`'s content (or retire the slot entirely
   and pick a different, unambiguous default), per the operator's own direct
   instruction. Do not merely rename the slot while leaving inappropriate art
   reachable under any name.
2. A real content-appropriateness review step for any asset that becomes a
   DEFAULT/FALLBACK selection specifically — a fallback is reached far more often and
   with less authorial intent than an explicitly-tagged selection, so it carries a
   higher bar, not the same bar.
3. Separately and additionally, land the review's own §0 `unregistered-asset` gate —
   a real, independently valuable hardening (every raster/SVG reaching a render must
   resolve through a registry by id, never a path guess) even though it would not have
   caught THIS specific instance (the asset was, in fact, registered).

## The broader HUD-shorts diagnosis, adopted

The operator's own framing, adopted as this ruling's thesis: the HUD is a **timeline
product being rendered as a page.** Reveals only add; nothing retires; there is no
narration, so there is no pacing authority; the short converges to a saturated slide.
Confirmed directly by this seat's own frame extraction: the entire document is visible
on one screen with no retirement, matching the review's own claim exactly.

### 1. Narration is the clock

Wire the existing narrate stage (materialize, content-hash cached) and the bed's
`grid.json` into a real `ScreenSchedule`: screen boundaries at section starts, block
entrances at their sentence's VO onset, both quantized to the nearest beat. Mix per the
shipped audio contract (bed −18 under VO, duck 6 dB on speech, `ebur128` gate on final
mix, sting open/close). **A HUD render without a VO track fails the build** — silence
is a bug, not a mode.

### 2. Screens, budgets, and retirement

A real `Screen` unit (kicker, ≤2 blocks, an optional `DemoRef`, a `[Beat, Beat]` span
from the narration schedule). Blocks enter at VO onset; **blocks retire** — exit on the
next downbeat — when their screen's span ends, before the next screen's first block
enters. Ink-coverage budget of the safe area ≤12% per keyframe, asserted, sampled once
per beat by the render gate. Block-length law: on-screen text is annotation, ≤~90
chars per block; longer sentences are narration-only with keywords promoted to screen
via the existing keyword-reveal machinery.

### 3. The demo layer

A small registry of animated demo props (`file-tree`, `terminal`, `chat`, `diagram`)
as the real visual anchor per screen, replacing prose. This episode's own subject
(local/global tool folder structure) has a natural, near-zero-authoring-cost demo: a
file tree where a tool moves from a skill folder to the project root while two import
lines type themselves in. `file-tree` first (covers roughly half the architecture
curriculum this product covers), `terminal` second. Demos animate on the beat grid;
their text goes through the same measured-type contract as everything else, fail-closed.

### 4. Layout, chrome, and the character stage slot

The HUD adopts the SAME occupancy model already shipped for comic-slides chrome
(RULING-338/341): safe area = frame minus chrome reservations, every text block and
demo placed by a solver against it, `hud-text-clipped` and `hud-chrome-collision`
assertions per sampled frame — this directly fixes the title-ink-cut-at-frame-top
defect this seat independently confirmed. The social footer's own right-edge overflow
gets the same fix; cut the handle row to ≤3 entries + domain. **The character gets a
reserved stage slot** (bottom-band corner, fixed size, behind the text plane, never
intersecting a block) — one character per short, expression per section via the
already-existing tag files, reacting to the actual beat content. Mid-copy character
placement (the exact mechanism that let the proposal-comic asset land mid-paragraph in
the confirmed incident) is deleted as a placement mode entirely.

## Dispatch order, per the review's own §5, adopted verbatim, with the incident fix as an explicit same-day zeroth item

0. **The brand-safety incident fix (this ruling's own top section)** — same-day,
   highest priority, ahead of everything below.
1. §4 safe-area solver + clipping assertions (title currently cut mid-glyph).
2. §1 narration wired as the clock; build fails without VO.
3. §2 screens + retirement + ink budget + the 90-char annotation law.
4. §4 character stage slot with per-section expressions.
5. §3 `file-tree` demo, then `terminal`.

## Acceptance on the re-render of this episode

No brand-inappropriate asset reachable by any registered path, including as a default/
fallback; VO present, bed ducked, `ebur128` green; no frame exceeds the 12% ink
budget; every block enters on its sentence's onset and exits at its screen's end; zero
ink outside the safe area, zero chrome collisions; title fully inside frame; the
character in the stage slot with ≥2 expressions across the short; the local/global
rule shown as an animating file tree; the unregistered-asset gate live; and the
specific `bylineExpressions.ts` default-fallback mechanism that produced this incident
fixed at its root, not patched at the one instance.

## Channel audit

The incident itself rests on the strongest possible provenance: direct operator
confirmation, not a peer review claim. This seat's own root-cause trace (the
`bylineExpressions.ts` default-fallback mechanism) is independently found by direct
code read, sharper than and correcting the review's own "unregistered-asset" framing
for this specific instance — stated plainly as a real, useful correction, not a
rejection of the review's own valuable and independently-adopted `unregistered-asset`
hardening as a separate, additional gate.

— DUCKTYPER Master (AGENT, RULING-206), 2026-08-21
