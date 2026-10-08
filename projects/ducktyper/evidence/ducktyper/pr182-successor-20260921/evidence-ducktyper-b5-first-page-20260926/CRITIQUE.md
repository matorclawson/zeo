# 976-circuit-breaker: critique history (org#730 Amendment 21 B5)

**Created:** 2026-09-26. **Render host:** macOS (darwin arm64), `dt comic-slides-render --protocol=976-circuit-breaker --brand=profrod`, one c5 run at a time.
**Branch:** `codex/b5-first-real-page` (ducktyper).
**Source article (read-only):** profrod-site `content/articles/use-a-circuit-breaker-when-retries-make-an-outage-worse.md`.
**Qualification:** UNKNOWN. These are self-critiques only; the operator judges the look.

Every round below was read slide by slide, as PNGs at 1080, and again as a contact sheet near phone width.

## Round 0: first attempts (not rendered)

- **Runs `20260926203411` and `20260926203505`.** Both refused before any slide painted: C3 rung 4 on all 7 panels, `camera:region`.
- **Cause, found with a layout probe against the real C3 ladder:**
  - Two balloons per panel, plus lines up to 65 characters, need a dialogue region taller than the room above Prof Rod's head at any zoom the K2 camera may use.
  - Split-v panels hold about 11 characters per line at the R1 floor.
  - The presenting poses are wide. At `x: left`, the side edges stop the camera zooming (s ≤ 1.49).
- **Changes:**
  - One balloon per panel, at most 10 words.
  - Single panels only.
  - `size: sm`.
  - Presenting poses carry the shortest lines.

## Round 1: run `20260926205109`

**What was weak:**
- **The camera cropped the metaphor props away.** K2 zooms as tight as the speaker allows, so on S3 the breaker and the failing server were cut at both frame edges and the lamp was lost.
- **The breaker's lamp sat under the closed handle.** The lamp was top centre, the same place as the red knob, so a closed breaker showed no green light.
- **The probe (S6/S7) was a huge flat envelope floating in the sky.** Its speed lines ran into Rod's head. It did not read as a call going to the breaker.
- **The smoke read as three grey boulders.**
- **The CTA slide.** The CTA panel goes to the C1 solver, which moves Rod to `right`, in front of the healthy server. The URL (`profrod.ai/articles/…`) wrapped to two huge lines in the lockup.
- **The cover title wrapped with a one-word orphan ("worse").** The cover sat on the plain `void` set, unlike every slide.
- **S7 ("new job ID") had nothing in the picture that said "new ID".**

**What changed and why:**
- **Engine: the K2 camera keeps a staged metaphor prop in the shot.** It is a sides constraint, like a character that does not speak (`comicChatBridge.ts`, `stagedProps`). Prop tops do not set the dialogue region, so balloons may overlap a prop's top as they overlap scenery. The book and mug stay dressing.
- **Props shrunk to a character's height:** the server to 0.36 of the short side, the breaker to 0.30.
- **The storm flies in from the panel's open side,** toward the centre, so it does not push the prop's box to the frame edge and pin the zoom.
- **The breaker was redrawn.** The lamp moved to the top-left bezel with a balancing bolt. The blade is shorter. Half-open is steeper (−58°), so the blade stays over the box.
- **The smoke is now a rising column of puffs** that get lighter and smaller as they rise.
- **The probe is 0.09 of the short side, at waist height, tilted up toward the breaker.** A new `probe-refused` kind shows the envelope knocked back under a red no-entry disc.
- **The CTA slide keeps a single prop at `left`** (the solver puts Rod right). The CTA URL is now `profrod.ai`, with the text "Read the full circuit-breaker lesson".
- **The title is now "When retries make it worse"** (one line). The cover keeps the opener's cardboard set, its props and Rod's rig pose (`synthesizeCoverSlide`).
- **S3 is reworded after probing variants:** "Caps guard jobs. A breaker guards the rest."

## Round 2: run `20260926205820`

**What was weak:**
- **Cover:** Rod stood at centre with the swamped server at `right`. The storm hid behind him, and the rack crowded his side.
- **S4 ("Closed: calls pass") and S3 were the same picture twice:** a closed breaker with nothing passing.
- **S7:** the "new job ID" idea was still invisible, because the refused envelope looked like any other.
- **S1** is a medium-long shot (s 1.75). The rack's foot and the pile are cropped at the bottom edge. This is the K2 camera's tightest-shot policy; the script cannot move it without losing the zoom the dialogue region needs.

**What changed and why:**
- **The cover keeps the opener's slot when it keeps the opener's stage props.** Rod stands at `left` and the storm reads between him and the rack.
- **S4 adds a probe envelope flying through the closed breaker,** so "calls pass" is drawn.
- **The refused envelope wears a bright yellow label tag** (a new label = a new job ID), under the no-entry disc.

## Round 3: run `20260926210153`

**Read as a whole:**
- **The arc works as a day passing:** 09:00 day, then golden, dusk and night.
- **The cast is consistent.** Prof Rod is drawn from the same six baked rig poses throughout, at one figure scale (tight heights within 1 px). The palette is the approved figure's own, and there is no sticker art anywhere in the deck.
- **Every balloon is one to three lines at 57 px or larger.** That is at least 30 px x-height at 1080, about 8.8 px at a 315 px column.

**Open, not fixed (named for the operator):**
- **The cover.** Below the cast, the lower half is empty slab. The cover has no dialogue, so it has no camera. The foreground flats frame it, but it is the weakest page.
- **The S1 bottom crop** (above).
- **The "09:00" and "+30 s" caption badges** paint as a full-width dark band (existing CaptionBadge chrome).
- **The expression heads** (worried, happy-grin, talking, determined) are the unreviewed candidates from `profrod-expression-heads-20260926-v1`.
- **Prof Rod's cardboard rim is thinner than the set's.** It is 5 sheet units on a 1094-unit figure, about 1–2 px at panel scale, against the set's 5 px. It matches the approved scene's own ratio, but the operator may want it matched to the set.
- **CTA staging depends on the C1 solver's choice of slot.** The camera frames that panel, then refuses it for the CTA lockup band. The solver does not know about stage props, so the script keeps the CTA's prop on the side the solver does not use.

## Final run: `20260926212605` (the delivered deck)

This run is round 3's script on the code as committed. The only changes since round 3 are lint refactors: the stage props were split into per-kind functions, and the media root now goes through `@sa/render-cli`.

Against round 3, 7 of 10 slides are byte-identical. S1, S3 and S5 differ in 1,326, 5,724 and 42 channel values out of 9.3 M. That is antialiasing-level, with no visible change.

## Files

- **Slides:** `20260926212605/976-circuit-breaker_S0…S9_linkedin-carousel.png`, plus the manifest, receipt and PDF.
- **Side by side with today's 973 @profrod:** `side-by-side-976-vs-973.png`. The 973 render is run `973-fixture-backpressure-slides/20260926210421`, and it is pixel-identical to the pre-branch `20260926173314`.
- **Pose library sheet:** `pose-library-profrod-final-cardboard.png`. In the sheet, each cell is fitted by width, so the wide presenting poses look smaller than the relaxed ones. In the comic every pose renders at one figure height.

## J1 follow-ups: run `20260926222914` (org#730 Amendment 26 J1, branch `codex/b5-j1-followups`)

Same script as the final run above, on the J1 engine: rig head boxes checked hair top to chin, key regions on every stage prop protected like a face, approved ranges from the clip, and staged props as obstacles in the fallback solver.

- **Byte-identical to `20260926212605`:** S0, S1, S2, S8, S9 (the servers' status lamp sits below Prof Rod's head top; the CTA slide's solver layout already cleared the breaker).
- **Changed:** S3–S7, every breaker slide. The breaker's lamp (and on S7 the no-entry disc) stands about level with the head, so the dialogue region now ends above it: the camera frames the panel slightly differently (the set sits lower, Rod a little lower and smaller on S3/S5/S6/S7; S4 slightly tighter). No balloon or tail reaches a lamp, handle, tag or disc; the text and balloons are unchanged.
- **Before/after sheet:** `before-after-j1.png`.
- **973 @profrod** (`--legacy-layout`, as the comparison runs were made): run `973-fixture-backpressure-slides/20260926223423`, pixel-identical to `20260926173314` and `20260926210421`.
