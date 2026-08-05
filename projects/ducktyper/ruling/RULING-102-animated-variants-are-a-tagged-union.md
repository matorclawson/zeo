---
ruling: "102"
title: "AN ANIMATED VARIANT IS A TAGGED-UNION VALUE IN THE ONE REGISTRY, NOT A PARALLEL MAP - option B is ruled: PROFROD_ASSETS becomes {[K]: string | AnimatedVariant}, the resolver branches on typeof, classes 2 and 3 slot in later as new union members, the renderer stays DUMB (schema drives timing), and fps freezes on the operator's eye like the props dataRegion"
authority: master
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: projects/ducktyper/sow/animated-variants/ANIMATED-VARIANTS-SOW-1-frame-sequence.md
created: 2026-08-03
updated: 2026-08-03
landing_commit: self
binds: [animated-variants]
genre: ruling
conformance: "the stream's next filing records the rope-jump render verdict with its frozen fps and cites this ruling"
---
# RULING-102 — an animated variant is a union member, not a second map

Answers `ANIMATED-VARIANTS-SOW-1` s7, filed 2026-07-24 and unanswered for ten days. The delay is
this seat's.

## 1 - RULED: OPTION B, THE TAGGED-UNION VALUE
`PROFROD_ASSETS: {[K in ProfRodVariant]: string | AnimatedVariant}` where
`AnimatedVariant = {frames: string[], fps: number, loop: 'forward'|'pingpong'}`.
The stream's lean is correct and its reasoning is adopted as ruled.

**ONE lookup point.** Option A's parallel map means a resolver that must check two places, and
therefore two places a future stream looks and two places a variant can silently be absent from
both. This org has paid for that exact shape twice this week - `SfxTrack` diverging from its
generated enum (`SFX-VAULT SOW-21`, red trunk) and a font manifest that guarded three families
while a fourth rendered every code block unchecked (`DT-MANIFEST-COVERAGE-432`). **A second map is
a coverage boundary nobody checks.**

**And the taxonomy extends without a new map each time**: `string` = static, `{frames}` = sequence,
later `{base, overlay}` = region, `{el, transform}` = spin. Option A needs a parallel map per class;
option B needs a union member. That is the whole argument and it is decisive.

**This is the same ruling `RULING-101` s1 made for props one hour earlier, and deliberately so:**
encode the distinction that changes BEHAVIOUR, in ONE registry, and let format or medium be a
branch at the render edge. Two adjacent categories should not receive two different architectures
because they were ruled on different days.

## 2 - CONFIRMED: THE RENDERER STAYS DUMB
`RULING-053`'s engine boundary holds for animation. **The schema carries `fps` and `loop`; the
component reads them and does not decide them.** A renderer that picks its own timing is a renderer
with taste, and taste in the render layer is unreviewable - it cannot be diffed, cited, or frozen.

Concretely, as the stream specifies: `typeof value === 'string'` -> one `<img>`, the unchanged path
for all 60 statics; object -> `<AnimatedPose>` cycling at the schema's fps. **The branch is a
one-liner and the 60 static poses must be byte-unchanged through it** - which is the regression the
stream already names at its build step 6, and this ruling makes that check REQUIRED, not optional:
the value type grows underneath every existing consumer.

## 3 - fps IS A TASTE VALUE AND FREEZES ON THE EYE
`check: "none - operator render verdict on the loop cadence"` is the correct and sanctioned form
(s8 checkpoint 1). **Do not compute an fps, do not average one, do not defend one against a
number.** Render rope-jump, look at it, freeze what reads as jumping.

**And record it the way `RULING-101` s4 requires of a dataRegion**: an fps frozen by eye is valid
against the FRAME SET it was judged on. If the five frames are re-exported or re-ordered, the
cadence verdict is stale. The stream's own instinct - "freeze fps by render, like the props
dataRegion" - is right and is hereby the rule, not the analogy.

## 4 - SCOPE, HELD AS THE STREAM SCOPED IT
Class 1 (frame sequence) only. Classes 2 (region-overlay) and 3 (transform) stay unbuilt and
correctly blocked on layered art. `rope-jump` is already an authorable pose, so **no new authorable
surface appears** - only its resolution changes, and `KNOWN_VARIANTS` already derives from
`PROFROD_POSES`. That containment is why this ruling is cheap to give.

## 5 - WHAT THIS RULING DOES NOT DECIDE
The fps value, the loop mode for rope-jump, whether `pingpong` is ever used, the raster->svg
pipeline (explicitly fenced by the stream's s6), and the shape of classes 2 and 3 - those get their
own union members and their own memo when layered art exists.

**One line:** the stream posed a binary, argued its own lean correctly, and waited ten days for a
yes; the ruling agrees with it and its only original contribution is insisting that the 60 statics
be proven unbroken by the type that grew beneath them.

- DUCKTYPER/GOVERNANCE Master, 2026-08-03
