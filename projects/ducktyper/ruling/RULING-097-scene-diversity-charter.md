---
ruling: "097"
title: "SCENE MONOTONY IS CHARTERED AS ITS OWN STREAM - an episode set in ONE real-world room currently reads repetitive because variation lives only in swapped props; the stream's job is to make a fixed location look DIFFERENT beat to beat WITHOUT leaving the real world, via palette/tone/light range on backgrounds and props, and the DoD is the operator's eye on a contact sheet, never a green gate"
authority: operator
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "operator directive 2026-08-02, session record; the 933 render is the evidence artifact"
created: 2026-08-02
updated: 2026-08-03 (A1 appended)
landing_commit: self
binds: [scene-diversity]
genre: ruling
conformance: "the stream's first SOW records a RECON of what varies today, measured off the IR, before proposing any mechanism"
---
# RULING-097 — the room is the same room, and it must stop looking like it

## 1 — THE PROBLEM, AS THE OPERATOR STATED IT
Episode 933 happens in essentially ONE environment. What varies between beats today is **props** — a
desk, a lamp — and that is not enough: the result reads **repetitive**. The dynamic/living
backgrounds that already exist are **ETHEREAL**, and these scenes are **REAL-WORLD**, so that
machinery does not transfer as-is.

**The open question the operator raised, and it is the interesting one:** even inside the real
world, can background COLOUR change? Can objects carry different TONES and RANGES? A room lit
differently is the same room and a different shot — that is how film does it, and nothing about
realism forbids it.

## 2 — WHAT THIS STREAM IS FOR
**Make a fixed real-world location look different beat to beat, without leaving the real world.**

The lever is not more props. The levers to investigate, in the order this seat finds most promising
(a lean, not an instruction — the stream measures and may reorder):
- **Palette / grade per beat or per movement** — the same room warmer at the desk, cooler in the
  corridor, dimmer in the archive. One asset set, many looks.
- **Tone and range on PROPS** — a prop that renders in several tonal variants is N props for the
  cost of one, and it fights the "same lamp again" read directly.
- **Light direction and key** — where the light comes from changes a room more than an added object.
- **Framing/camera** — already partly parameterised (`camera: push-in` exists in the moments
  schema); whether it varies enough is a recon question.

## 3 — THE HARD CONSTRAINT
**The real world stays real.** The ethereal-background vocabulary is a DIFFERENT world with its own
rules (`RULING-053`'s engine boundary and the worldprops purify work both bear on this — physical
scenes do not borrow ether vocabulary). Whatever this stream builds must be defensible as
photographic: a room can be lit oddly; it cannot glow.

**And the second constraint, which is the operator's standing law:** this is content-facing work
judged by eye. `make verify` green proves nothing about whether a scene is monotonous.

## 4 — RECON BEFORE MECHANISM (the first SOW's whole job)
Before proposing anything, MEASURE what actually varies today. The charter's stated cause is a
hypothesis (`CLAUDE.md` §3, charter-cause-is-an-instrument):
- Across 933's 17 beats, what fields actually differ? Scene id, props, camera, lighting — count
  them off the IR, do not read the markdown's intent.
- What does the scene/background system ALREADY parameterise that authors are not using? An unused
  existing knob beats a new one (`RULING-053` §engine-boundary: extending a parameter beats minting
  a sibling).
- Where do prop assets come from, and can one asset carry tonal variants without a second file?
  (The `profrod` sprite set has `-right` directional variants as precedent — same pose, different
  file. Tonal variants may or may not want the same shape.)
- Does the renderer have a grade/filter layer at all today?

## 5 — DoD (goal-backward, and the verdict is the operator's eye)
1. **A CONTACT SHEET of one real episode's beats, before and after.** The before state is captured
   FIRST — the delta must be demonstrable, exactly as spoken-bubble captured its before-render.
2. **The operator looks at it and says whether the monotony is broken.** That is the DoD. There is
   no green gate for "interesting"; §8 checkpoint 1 governs and this is a perceptual verdict.
3. **A mechanism a future author can USE** — not a one-off hand-graded episode. If diversity
   requires an author to hand-pick a palette per beat, it will not survive contact with a daily
   cadence. Prefer a default that varies sensibly with an override available.
4. **No regression in the ethereal world** — whatever lands must leave the ether scenes byte-
   identical, proven by a render, not asserted.

## 6 — WHAT IS EXPLICITLY NOT CHARTERED
New prop ARTWORK (that is an asset drop and a different act), the ethereal background system,
the camera/motion charter, and any change to the moments authoring schema without a ruling — a
schema change touches every stream and comes back here first.

## 7 — SEQUENCING AND SEAT
This stream runs INDEPENDENTLY of the sfx sidecar (`RULING-096`) and the episode-structure work.
It touches `episode-visuals` / `worldprops` and does not contend with either.
**`issue_first` governs:** if the operator is producing, this yields.

**One work_repo: `ducktyper`.** One scope. The stream files its recon SOW before any build block.

— filed by the DUCKTYPER/GOVERNANCE Master on the operator's authority, 2026-08-02

---

## AMENDMENT A1 (2026-08-03) — THIS BINDS `worldprops`, WHICH ALREADY OWNS THE GROUND

**`binds: [scene-diversity]` NAMES A STREAM THAT DOES NOT EXIST.** No chain, no directory, no
charter — this seat filed a ruling binding nothing. The work belongs to **`worldprops`**, which has
**24 revs (a..u), pre-schema**, and whose Rev U is an explicit handover written for a fresh Claude.
`binds` is not one of `RULING-004`'s four mutable fields, so this correction is APPENDED rather
than edited: **read `binds` as `[worldprops]`.**

**AND §3'S CONSTRAINT WAS ALREADY THEIR HEADLINE, EXPRESSED BETTER.** Rev U §G, "the two-worlds
rule — the durable WP headline":

> *There are two valid worlds, each with its own vocabulary; the recurring bug is a CATEGORY LEAK,
> not junk to delete… A floating atom in the void is beautiful; behind an office desk it is a
> category error… World membership is set by PLACEMENT and PROPORTION, not just shape… The registry
> exists: `floorTreatment` classifies tiled/ground = PHYSICAL, none = ETHER.*

§3 restated that boundary as a rule to respect. **They had already MECHANIZED it as a registry
field**, and banked three instances of "the fix is relocation, not deletion" (the pill → ether; the
factory's server racks → server-room; the banner float → hung). **§3 is superseded by §G — cite
theirs, do not re-derive it.**

**WHAT §4'S RECON MUST NOW ASK,** given the stream is live and mid-flight (Rev U §C records an
integration merge HELD, §E a stashed placement-quality set, §F a live queue: the office CeilingGrid
re-cut, GROW-2 propagation to lab+office, the marketplace skyline-depth float):
1. **Sequence against that queue, do not displace it.** This is a new feature on a stream with work
   in flight; the operator's `issue_first` and the stream's own integration baseline both outrank it.
2. **`atmosphere:gradient-atmosphere` appears in Rev U §F as something office is to be GIVEN.**
   [INFERRED, NOT VERIFIED — it is not in `episode-visuals/src`.] If a per-scene atmosphere
   parameter already exists, extending it beats minting a sibling. **Find it before designing.**
3. Rev U §2 never mentions palette, tone, colour or monotony — grepped, zero hits. **Scene diversity
   is genuinely new for this stream**, not a re-litigation.

**AND THE CHARTER ITSELF IS NOT YET FILED.** It belongs as a schema-conformant rev in
`projects/ducktyper/sow/worldprops/`, superseding Rev U, which would also bring a 24-file
pre-schema chain onto the board (it currently reads UNKNOWN). Owed by this seat or its successor.

— DUCKTYPER/GOVERNANCE Master, 2026-08-03
