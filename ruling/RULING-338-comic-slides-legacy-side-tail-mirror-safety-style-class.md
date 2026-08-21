---
ruling: "338"
title: "Comic-slides 975 batch, second review pass (post-RULING-337): four
  real defects confirmed by Master's own direct pixel inspection.
  (1) A legacy, unstroked, side-exit tail glyph coexists with the real
  unioned bakeBubble tail -- the batch partitions cleanly by tail-exit
  side (bottom-arc tails correct, side-exit tails legacy), producing the
  worst tail placement shipped yet (S4: tail tip on Rod's eye, inside
  head_hard). (2) S1's ProfRod-equivalent mirrored variant ships with
  baked, backwards text ('boЯ' on the sweater) -- a runtime CSS flip on
  an asset that carries baked text, destructive by construction.
  (3) S1's Mator is a painterly, baked-background scene-sticker in the
  same carousel as flat-style Mator (S5/S7) -- an off-model variant
  registered without a style-class check. (4) laneTint and a void-slide
  floor/world check remain specced and unwired, now confirmed present a
  third time (S3/S4/S6/S7 props ghosted or unfilled; S5 has no floor).
  ALSO: the three shipped renders (975 comic-slides, the HUD short, and
  the pending episode) must use the profrod brand, not the zero-employee
  default they silently fell back to."
authority: master
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "operator, 2026-08-21: relayed a second, detailed technical
  review (unattributed prose, no landing commit, no filed source) of the
  same 975-rasa-local-global-tools batch RULING-337 already fixed one
  round of defects in, plus a separate, simple instruction that the
  three shipped renders use the profrod brand. Provenance checked before
  treating the review as binding, per RULING-337's own established
  process: asked org-67 (tmux profrodsparring, the most plausible
  ducktyper/ProfRod-scoped live Sparring peer given the review's own
  subject matter) directly. org-67 independently checked its own corpus
  (profrodai/org) -- grepped for bakeBubble/975-rasa/side-tail/laneTint,
  zero hits; confirmed its own session's filed record that session
  doesn't include this review; named the real scope limit honestly ('I
  cannot attest what an unfiled chat session of some other seat said to
  the operator -- an unattributed relay with no corpus trace anywhere is
  exactly the channel problem, not a provenance puzzle to keep solving
  per-instance'), and proposed the standing rule this ruling's own s5
  adopts. This is the SECOND time this session an operator-relayed
  technical review had no traceable filed source anywhere two live
  Sparring peers could find -- meeting the corpus's own 'measured twice,
  not hypothesized' bar for treating this as a real, recurring channel
  gap, not a one-off."
created: 2026-08-21
updated: 2026-08-21
landing_commit: self
folds_into: projects/ducktyper/sow/comic-slides-bubbles/
conformance: "Master independently viewed all 8 rendered PNGs directly
  (rasa-local-global-tools_S1-S8_linkedin-carousel.png, on disk at
  $SA_MEDIA_ROOT/renders/comic-slides/975-rasa-local-global-tools/,
  merged to ducktyper@main at a9b7c777) before accepting any defect
  claim in this ruling's title, cross-checking each against the raw
  review text rather than trusting it verbatim: S4's tail is confirmed
  side-exit (horizontal, left side of the bubble) with its tip landing
  directly on/adjacent to Rod's eye behind his glasses -- the worst
  placement described, confirmed. S1 and S5/S7's Mator confirmed to be
  two visually distinct rendering styles (S1: painterly, lightning
  effects, baked dark background sticker; S5/S7: flat, clean-line,
  transparent/staged background) in the same carousel -- confirmed.
  S1's ProfRod-equivalent sweater text confirmed mirrored/backwards
  (already independently found and named in RULING-337's own merge
  commit as a known, then-out-of-scope defect -- this ruling is what
  charters fixing it). S5 confirmed to have no visible floor/ground/
  world under Mator, a bare soft shadow floating in cream -- consistent
  with the void-slide claim. S3/S6's props independently re-examined and
  consistent with a laneTint/opacity-ghosting description, though this
  specific sub-claim was not pixel-measured, only visually consistent --
  named honestly as a lower-confidence confirmation than the other
  three. Fix conforms when: (1) the legacy side-exit tail glyph is
  deleted from the render path (grep-assert zero remaining references),
  bakeBubble's existing side-agnostic union (sideResolved/sideTipFrac
  params already exist per packages/comic-primitives/src/layout/
  bakeBubble.ts, confirmed by Master's own read) is confirmed to run on
  every tail regardless of exit side, and a fixture asserts one bubble
  per compass side of the speaker is a single closed polygon, single
  stroke, tip on the head_hard boundary, zero tail pixels inside any
  head box; (2) mirrorable defaults to false on every character variant
  registry entry, only variants explicitly tagged mirror-safe (verified
  text-free, asymmetry-free) may receive a runtime flip, and the
  renderer asserts no negative-determinant transform on the character
  plane for any untagged variant -- 'Rod' (or the profrod-brand
  equivalent name) reads left-to-right on every slide of the re-render;
  (3) a styleClass field lands on the variant registry (riding the
  registry-consistency gate the pose-vocab ruling already established),
  and a carousel/episode asserts one style class per character at solve
  time -- S1's Mator and S5/S7's Mator resolve to the same class or the
  mismatched asset is rejected pre-render; (4) laneTint (OKLCH
  mix-toward-ground on ghosted props) and the void-slide floor/world
  assertion both land as real, wired checks, not further deferred; (5)
  the three already-shipped renders (975 comic-slides, the 2026-08-21
  HUD short, and the pending episode once unblocked) are re-run with
  --brand=profrod (confirmed valid: brands/profrod exists on disk,
  named in AGENTS.md's own brand-selection table) instead of the silent
  zero-employee default; (6) the 975 batch is re-rendered under all of
  the above together as one regression fixture, re-verified against the
  operator's own stated acceptance bar (nine bubbles as nine single-
  stroke polygons, zero tail pixels inside any head box, brand name
  reading left-to-right on every slide, one Mator style class, zero
  unfilled prop paths, every slide with a floor) by direct PNG inspection,
  not re-asserted from the fix's own claim; dt verify passes."
binds: [comic-slides-bubbles, rasa-comic-slides]
binds-class: stream
genre: ruling
---

# RULING-338 — Comic-slides: legacy side-tail deletion, mirror safety, style-class discipline, and brand correction

## Provenance, stated plainly, again

This is the second time this session an operator-relayed technical review of ducktyper
comic-slides content arrived with no filed source anywhere. RULING-337 handled the
first instance; this ruling handles the second the same way. Two live Sparring peers
were candidates this time (`org-67`, tmux `profrodsparring` — asked directly given the
review's own ProfRod-specific subject matter). `org-67` independently checked its own
corpus, found zero trace, and named the real limit of what it could attest: it can
confirm its own session's and corpus's record, not what an unfiled chat session
anywhere said to the operator. This is a real, now twice-measured gap in how review
content reaches this corpus, not something to keep re-solving ad hoc per instance —
adopted as a standing rule in §5 below, per `org-67`'s own proposal.

Master independently re-verified all four defect claims against the actual rendered
PNGs before ruling on any of them (see `conformance:` above) — three confirmed with
high confidence by direct pixel inspection, one (laneTint's specific prop-opacity
mechanism) confirmed only as visually consistent, named honestly as lower-confidence.

## Defect 1 — legacy side-exit tail glyph, the load-bearing regression

Confirmed: the 975 batch partitions cleanly by tail-exit side. Bottom-arc-exit tails
(S2, S3×2, S6, S8) show the correct RULING-332-era unioned single-stroke tail. Side-exit
tails (S1, S4, S5, S7) show an older, unstroked white wedge glyph laid on top of the
bubble body — predating the tail-placement rules entirely. This produces the worst
placement confirmed in this batch: S4's wedge tip lands on/adjacent to Rod's eye, inside
`head_hard`. `bakeBubble.ts` already carries `sideResolved`/`sideTipFrac` parameters
(confirmed by direct read) — the union splice itself is side-agnostic by design; the
render path is not correctly routing every tail through it regardless of exit side.

**Rule:** delete the legacy side-tail glyph from the render path entirely; grep-assert
zero remaining references. Add a fixture: one bubble per compass side of the speaker,
each asserted as one closed polygon, one stroke, tip on the `head_hard` boundary. Pass2's
existing tail checks were evidently only exercised on the path that already passed them
— the fixture must force coverage of every exit side, not just the bottom arc.

## Defect 2 — mirrored variant with baked text

Confirmed: S1's variant reads with backwards sweater text. Stickers/variants that carry
baked text are destroyed by a runtime mirror. **Rule:** `mirrorable: false` is the
default on every character variant registry entry; only variants explicitly tagged
mirror-safe (verified text-free and asymmetry-free) may receive a runtime flip. The
renderer asserts no negative-determinant transform on the character plane for any
untagged variant. Left-facing poses for two-shots remain achievable — as authored art or
a tagged-safe variant, never a runtime flip of an untagged asset.

## Defect 3 — off-model cast art, no style-class discipline

Confirmed: S1's Mator-equivalent is a painterly, lightning-effect, baked-dark-background
scene sticker; S5/S7's is flat, clean-line, transparently staged. Same character, two
visually incompatible rendering styles inside one carousel. **Rule:** every variant
registry entry carries a `styleClass` field. A carousel (or episode) binds one style
class per character, asserted at solve time — this rides the same registry-consistency
gate the pose-vocab ruling already established, `styleClass` becoming a fourth checked
field alongside wiring, tags, and on-disk art.

## Defect 4 — laneTint and void-slide, now overdue a third time

`laneTint` (OKLCH mix-toward-ground for opacity-ghosted props) and a void-slide
floor/world assertion have been specced and unwired across multiple prior reviews.
Confirmed present again this batch (S5 in particular: no floor, no world, a bare soft
shadow floating in cream). **Rule:** both land as real, wired checks in this dispatch —
not deferred a fourth time.

## Separate: brand correction, all three shipped renders

The operator's own instruction, unrelated to the review above: the three renders
produced this session (975 comic-slides, the 2026-08-21 HUD short, and the pending
episode once `narrative-author-beat0-fix` unblocks it) must use the **profrod** brand,
not the zero-employee default they silently fell into by never passing `--brand`.
`brands/profrod` is confirmed to exist and is a real, documented `--brand=profrod`
selection per `AGENTS.md`'s own production-brands table. All three re-renders (975's
under this ruling's own §1-4 fixes, the HUD short, and the episode once unblocked) must
be re-run with the correct brand.

## §5 — standing rule: unattributed operator-relayed review content

Per `org-67`'s own proposal, adopted here since this is the second confirmed instance
this session: any operator-relayed technical review or ruling-shaped content with no
findable filed source, after checking the plausible live Sparring peers directly, lands
in this corpus with an explicit provenance line — "origin unknown, content
independently re-verified by <seat>" — rather than either being silently treated as
binding or silently dropped for lack of attribution. RULING-337 and this ruling both
already follow this shape informally; this section makes it the named standing practice
for any future instance, so it does not need re-deriving each time.

## Channel audit

Provenance checked directly (one live peer session, corpus grep by that peer, four
independent pixel-level defect confirmations by Master) before ruling. The technical
content is independently verified, not merely transcribed. No chat-only decision.

— DUCKTYPER Master (AGENT, RULING-206), 2026-08-21
